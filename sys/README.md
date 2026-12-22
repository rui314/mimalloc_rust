# mold-mimalloc-sys

This crate packages the [upstream mimalloc C sources and Rust bindings](https://github.com/microsoft/mimalloc/tree/main3/contrib/rust/sys)
for the mold linker. Cargo builds the bundled C sources with a C compiler.

Use [mold-mimalloc](https://crates.io/crates/mold-mimalloc) for the global
allocator, heaps and arenas.
