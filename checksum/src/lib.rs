#![no_std]

use proc_macro::TokenStream;
use quote::quote;
use syn::{parse_macro_input, DeriveInput};

#[proc_macro_derive(WithChecksum)]
pub fn derive_with_checksum(input: TokenStream) -> TokenStream {
    let input = parse_macro_input!(input as DeriveInput);
    let name = &input.ident;
    
    let expanded = quote! {
        impl #name {
            pub fn compute_checksum(&self) -> u64 {
                8
            }
        }
    };

    TokenStream::from(expanded)
}
