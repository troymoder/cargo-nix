# Omicron

This test ports [Omicron](https://github.com/oxidecomputer/omicron), what probably is the larget rust monorepo currently, to use our build rules. It is sort of a nice way to check that our rules seem to work in the broader ecosystem. 

This workspace has ~200 members with source patching / replacing / git dependencies and various other things. 

Its not included in our regular checks because building its dependencies takes a very long time. Nix caches this and so in the future I might add it to the regular checks. For now you can build it via `just`

| Command                      | Does                                          |
| ---------------------------- | --------------------------------------------- |
| `just omicron check`         | `cargo check --release --workspace`           |
| `just omicron build`         | `cargo build --release --workspace`           |
| `just omicron clippy`        | `cargo clippy --release --workspace`          |
| `just omicron is-current`    | ensures the Cargo.nix is up-to-date.          |
| `just omicron deterministic` | checks if all members are deterministic       |
| `just omicron-eval`          | times how long it takes to eval the nix drv.  |
