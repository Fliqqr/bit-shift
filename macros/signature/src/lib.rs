#![allow(static_mut_refs)]

extern crate proc_macro;

use std::{
    collections::HashMap,
    sync::{LazyLock, Mutex},
};

use proc_macro::TokenStream;
use proc_macro2::TokenStream as TokenStream2;
use quote::{ToTokens, format_ident, quote};
use rng::random;
use syn::{ItemFn, ItemMod, parse_macro_input};

static mut FUNCTION_SIGNATURES: LazyLock<Mutex<HashMap<String, u32>>> =
    LazyLock::new(|| Mutex::new(HashMap::new()));

// Generates signature for each function within the block
#[proc_macro_attribute]
pub fn cfcss_root(_args: TokenStream, input: TokenStream) -> TokenStream {
    let input_clone = input.clone();

    let module = parse_macro_input!(input as ItemMod);
    // let mod_name = &module.ident;

    if let Some((_, items)) = &module.content {
        for item in items {
            if let syn::Item::Fn(func) = item {
                // let func_name = &func.sig.ident;
                let func_sig_name = format_ident!("{}_FUNC_SIGN", &func.sig.ident);
                let signature: u32 = random();

                unsafe {
                    let mut lock = FUNCTION_SIGNATURES.lock().unwrap();
                    lock.insert(func_sig_name.to_string(), signature);
                }
            }
        }
    }

    input_clone
}

#[proc_macro_attribute]
pub fn signed(_attr: TokenStream, item: TokenStream) -> TokenStream {
    let input = parse_macro_input!(item as ItemFn);
    let fn_name = &input.sig.ident;
    let fn_block = &input.block;
    let fn_sig = &input.sig;

    let func_sig_name = format_ident!("{}_FUNC_SIGN", fn_name);
    let signature = unsafe {
        let lock = FUNCTION_SIGNATURES.lock().unwrap();
        *lock
            .get(&func_sig_name.to_string())
            .expect("Signature not found")
    };

    let edges = generate_edges(
        fn_name.to_string(),
        signature,
        fn_block.to_token_stream().into(),
    );

    let output = quote! {
        #[allow(non_upper_case_globals)]
        #[used]
        static #func_sig_name: u32 = #signature;

        // pub here is temporary and should be handled better
        pub #fn_sig {

            #(#edges)*

            unsafe {
                if #func_sig_name != RUNTIME_SIGNATURE {
                    // This needs to trigger an exception, returning error isn't enough
                    return Err("Signature mismatch");
                }
            }

            #fn_block
        }
    };

    TokenStream::from(output)
}

fn generate_edges(
    source: String,
    source_signature: u32,
    function_body: proc_macro::TokenStream,
) -> Vec<TokenStream2> {
    let mut output = Vec::new();

    for token in function_body {
        match token {
            proc_macro::TokenTree::Ident(ident) => {
                let dest_signature = unsafe {
                    let func_sig_name = format_ident!("{}_FUNC_SIGN", &ident.to_string());

                    let lock = FUNCTION_SIGNATURES.lock().unwrap();
                    match lock.get(&func_sig_name.to_string()) {
                        Some(s) => *s,
                        None => continue,
                    }
                };

                let edge_signature_name =
                    format_ident!("{}_TO_{}_EDGE_SIGNATURE", source.clone(), ident.to_string());
                let signature = source_signature ^ dest_signature;

                output.push(quote! {
                    #[used]
                    static #edge_signature_name: u32 = #signature;

                    unsafe {
                        if #edge_signature_name != RUNTIME_SIGNATURE {
                            return Err("idk");
                        }
                    }
                });
            }
            proc_macro::TokenTree::Group(group) => {
                output.extend_from_slice(&generate_edges(
                    source.clone(),
                    source_signature,
                    group.stream(),
                ));
            }

            _ => (),
        }
    }
    output
}
