#!/bin/sh
# Refresh both crates from the same mimalloc checkout.
set -eu
cd "$(dirname "$0")"
rust=sys/mimalloc/contrib/rust

cp sys/mimalloc/LICENSE .
mkdir -p src sys/src tests
cp "$rust/build.rs" .
cp "$rust/sys/build.rs" sys/
cp "$rust"/sys/src/*.rs sys/src/
for file in "$rust"/src/*.rs "$rust"/tests/*.rs; do
    sed 's/mimalloc::/mold_mimalloc::/g' "$file" > "${file#"$rust"/}"
done

# Keep the dependency key so the Rust imports and feature names match upstream.
for file in Cargo.toml sys/Cargo.toml; do
    sed -e 's/^name = "mimalloc/name = "mold-mimalloc/' \
        -e 's|^repository = .*|repository = "https://github.com/rui314/mimalloc_rust"|' \
        -e 's/^mimalloc-sys = { /mimalloc-sys = { package = "mold-mimalloc-sys", /' \
        -e 's|^include = \["/src", "/tests"|include = ["/LICENSE", "/src", "/tests"|' \
        "$rust/$file" > "$file"
done

# The longer crate name can change line wrapping in the tests.
cargo fmt --all
