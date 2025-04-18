#![allow(static_mut_refs)]

extern crate proc_macro;

use proc_macro2::TokenStream;
use quote::{ToTokens, format_ident, quote};
use std::collections::HashMap;
use syn::{Ident, ItemFn, ItemMod, parse_macro_input};

use rng::increment;

#[derive(Hash, PartialEq, Eq, Clone)]
struct FunctionNode {
    name: String,
    signature: u32,
    difference: u32,
    adjuster: Option<u32>,
    destinations: Vec<String>,
    predecessors: Vec<String>,
}

impl FunctionNode {
    fn new(name: String, signature: u32) -> Self {
        Self {
            name,
            signature,
            // Only in entry, other nodes will be adjusted
            difference: signature,
            adjuster: None,
            destinations: Vec::new(),
            predecessors: Vec::new(),
        }
    }
}

fn get_predecessors(func_graph: &HashMap<String, FunctionNode>, func_name: &String) -> Vec<String> {
    let mut out = Vec::new();

    for (name, node) in func_graph.iter() {
        if node.destinations.contains(func_name) {
            out.push(name.clone());
        }
    }

    out
}

fn generate_graph(
    func_name: String,
    func_body: TokenStream,
    func_graph: &mut HashMap<String, FunctionNode>,
) {
    for token in func_body {
        match token {
            proc_macro2::TokenTree::Ident(ident) => {
                // Possibly found a function call
                if let Some(node) = func_graph.get_mut(&func_name.to_string()) {
                    node.destinations.push(ident.to_string());
                } else {
                    panic!("How did we get here?")
                }
            }
            proc_macro2::TokenTree::Group(group) => {
                generate_graph(func_name.clone(), group.stream(), func_graph);
            }

            _ => (),
        }
    }
}

fn process_function(
    func: &ItemFn,
    sig_name: Ident,
    dif_name: Ident,
    adj_name: Option<Ident>,
    functions: &mut Vec<TokenStream>,
    is_fan_in: bool,
) {
    let fn_sig = &func.sig;
    let fn_block = &func.block;
    let fn_attrs = &func.attrs;

    // let mut fn_inner_sig = fn_sig.clone();
    // fn_inner_sig.ident = format_ident!("_{}_inner", fn_sig.ident);

    let apply_adjuster = if is_fan_in {
        quote! { RUNTIME_SIGNATURE ^= RUNTIME_ADJUSTER; }
    } else {
        quote! {}
    };

    // We only need to apply signature adjusters if the node is a fan-in node
    let update_adjuster = match adj_name {
        Some(adj_name) => quote! { RUNTIME_ADJUSTER = #adj_name; },
        None => quote! {},
    };

    let sig_name_str = sig_name.to_string();

    functions.push(quote! {
        #(#fn_attrs)*
        pub #fn_sig {

            const START_ERROR_MSG: &'static str = concat!("SIG MISMATCH (START):", #sig_name_str);
            const END_ERROR_MSG: &'static str = concat!("SIG MISMATCH (END):", #sig_name_str);

            // use alloc::format;
            // use crate::utils::print::println;

            // unsafe {
            //     println(&format!("[S] {}", #sig_name_str));
            //     println(&format!("[S] G: {}, D: {}", RUNTIME_SIGNATURE, RUNTIME_ADJUSTER));
            //     println(&format!("[S] s: {}, d: {}", #sig_name, #dif_name));
            // }

            /*
                TODO: Gotta get rid of stack usage if this is
                to ever be compatible with checkpoints
            */
            // Last adjuster stored on the stack - temporary
            let last_adjuster = unsafe {

                // Update the runtime signature using the signature difference
                RUNTIME_SIGNATURE ^= #dif_name;
                #apply_adjuster

                if #sig_name != RUNTIME_SIGNATURE {
                    // use alloc::format;
                    // use crate::utils::print::println;

                    // println(&format!("S: {}, A: {}", RUNTIME_SIGNATURE, RUNTIME_ADJUSTER));
                    // println(&format!("s: {}, d: {}", #sig_name, #dif_name));

                    crate::checkpoint::return_to_checkpoint(START_ERROR_MSG);

                    // panic!("SIG MISMATCH: {} (START)", #sig_name_str);
                }

                let adj = RUNTIME_ADJUSTER;

                #update_adjuster

                adj
            };

            // This is to prevent the function from returning early if fn_block contains "return"
            // Use this could be avoided by prohibiting the use of "return"
            let output = (move || {
                #fn_block
            })();

            // Roll-back runtime signature before returning
            unsafe {
                // End of function check
                if #sig_name != RUNTIME_SIGNATURE {
                    // use alloc::format;
                    // use crate::utils::print::println;

                    // println(&format!("S: {}, A: {}", RUNTIME_SIGNATURE, RUNTIME_ADJUSTER));
                    // println(&format!("s: {}, d: {}", #sig_name, #dif_name));

                    crate::checkpoint::return_to_checkpoint(END_ERROR_MSG);

                    // panic!("SIG MISMATCH: {} (END)", #sig_name_str);
                }

                RUNTIME_SIGNATURE ^= #dif_name;
                #apply_adjuster;

                RUNTIME_ADJUSTER = last_adjuster;
            }

            // unsafe {
            //     println(&format!("[E] {}", #sig_name_str));
            //     println(&format!("[E] G: {}, D: {}", RUNTIME_SIGNATURE, RUNTIME_ADJUSTER));
            //     println(&format!("[E] s: {}, d: {}\n--", #sig_name, #dif_name));
            // }

            output
        }
    });
}

// Generates signature for each function within the block
#[proc_macro_attribute]
pub fn cfcss_root(
    _args: proc_macro::TokenStream,
    input: proc_macro::TokenStream,
) -> proc_macro::TokenStream {
    let module = parse_macro_input!(input as ItemMod);

    let Some((_, items)) = &module.content else {
        panic!("CFCSS block must contain body");
    };

    // * -- FIRST PASS - CONSTRUCT FUNCTION GRAPH -- *
    let mut function_graph = HashMap::<String, FunctionNode>::new();

    for item in items {
        if let syn::Item::Fn(fn_item) = item {
            let fn_name = fn_item.sig.ident.to_string();

            // Add top-level function to the graph and generate a random signature for it
            function_graph.insert(
                fn_name.clone(),
                FunctionNode::new(fn_name.clone(), increment()),
            );

            // Parse function body and add all sub-calls to the graph
            generate_graph(
                fn_name,
                fn_item.block.to_token_stream(),
                &mut function_graph,
            );
        }
    }

    // * -- MID-PASS - DIFF & ADJUST -- *
    // Parse function graph and generate signature differences + adjusters if necessary
    for src_node in function_graph.clone().into_values() {
        let preds = get_predecessors(&function_graph, &src_node.name);

        // Entry node
        if preds.is_empty() {
            continue;
        }

        let mut iter = preds.iter();

        let random_pred_node = function_graph
            .get(iter.next().unwrap())
            .cloned()
            .expect("Non-entry function without predecessor");

        let node = function_graph.get_mut(&src_node.name).unwrap();
        node.difference = src_node.signature ^ random_pred_node.signature;

        // If src_node only has 1 predecessor this loop is skipped
        for pred in iter {
            let node = function_graph.get_mut(pred).unwrap();

            if node.adjuster.is_none() {
                node.adjuster = Some(node.signature ^ random_pred_node.signature);
            }
        }
    }

    // * -- LAST PASS - EDIT AND RETURN MODULE BODY -- *
    let mut signatures = Vec::new();
    let mut module_functions = Vec::new();
    let mut module_body = Vec::new();

    for item in items {
        if let syn::Item::Fn(fn_item) = item {
            let fn_name = fn_item.sig.ident.to_string();
            let node = function_graph.get(&fn_name).unwrap();

            let sig_name = format_ident!("__{}_SIG", fn_name);
            let dif_name = format_ident!("__{}_DIF", fn_name);

            let sig_value = node.signature;
            let dif_value = node.difference;

            signatures.push(quote! {
                const #sig_name: u32 = #sig_value;
                const #dif_name: u32 = #dif_value;
            });

            let adj_name = match node.adjuster {
                Some(adj_value) => {
                    let adj_name = format_ident!("__{}_ADJ", fn_name);
                    signatures.push(quote! {
                        const #adj_name: u32 = #adj_value;
                    });
                    Some(adj_name)
                }
                None => None,
            };

            let is_fan_in = get_predecessors(&function_graph, &fn_name).len() > 1;

            process_function(
                fn_item,
                sig_name,
                dif_name,
                adj_name,
                &mut module_functions,
                is_fan_in,
            );
        } else {
            module_body.push(item);
        }
    }

    let mod_ident = &module.ident;

    let output: TokenStream = quote! {
        pub mod #mod_ident {
            static mut RUNTIME_SIGNATURE: u32 = 0;
            static mut RUNTIME_ADJUSTER: u32 = 0;

            #(#signatures)*

            #(#module_functions)*
            #(#module_body)*

            /// Function to explicitly set the RUNTIME_SIGNATURE of the block
            /// to the SIG of entry, allowing entry function to be called
            pub fn unlock() {}
        }
    };

    output.into()
}

#[proc_macro_attribute]
pub fn entry(
    _attr: proc_macro::TokenStream,
    item: proc_macro::TokenStream,
) -> proc_macro::TokenStream {
    let input = parse_macro_input!(item as ItemFn);

    let fn_attrs = &input.attrs;
    let fn_block = &input.block;
    let fn_sig = &input.sig;

    let output = quote! {
        #(#fn_attrs)*
        pub #fn_sig {

            let last_sig = unsafe { RUNTIME_SIGNATURE };
            let last_adj = unsafe { RUNTIME_ADJUSTER };

            unsafe {
                // Calling entry resets the runtime signature and adjuster,
                // otherwise we would only be able to call entry once
                RUNTIME_SIGNATURE = 0;
                RUNTIME_ADJUSTER = 0;
            }

            let output = {
                #fn_block
            };

            unsafe {
                RUNTIME_SIGNATURE = last_sig;
                RUNTIME_ADJUSTER = last_adj;
            }

            output
        }
    };
    output.into()
}
