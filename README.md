# mold-mimalloc

This crate packages the [upstream Rust bindings for mimalloc](https://github.com/microsoft/mimalloc/tree/main3/contrib/rust)
for the [mold linker](https://github.com/rui314/mold). Both `mold-mimalloc` and
`mold-mimalloc-sys` use the version number of the bundled mimalloc release.
The `-sys` crate includes the C sources, so building requires a C compiler.

## Usage

```toml
[dependencies]
mimalloc = { package = "mold-mimalloc", version = "3" }
```

```rust
#[global_allocator]
static GLOBAL: mimalloc::MiMalloc = mimalloc::MiMalloc;
```

See the [upstream README](https://github.com/microsoft/mimalloc/tree/main3/contrib/rust#options)
for build features, runtime options and the heap and arena APIs.

## Updating the packages

The `sys/mimalloc` submodule supplies both the Rust bindings and the C sources.
Choose a release tag and run the following from the repository root.

```sh
git submodule update --init
git -C sys/mimalloc fetch --tags
git -C sys/mimalloc switch --detach v3.7.2
./update.sh
cargo test --workspace
cargo package --workspace --allow-dirty
```

Review the changes, including the submodule revision, and commit them together.
Publish `mold-mimalloc-sys` first. The wrapper depends on that exact version.
