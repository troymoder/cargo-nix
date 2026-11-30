# Helpers for working on cargo-nix. Run `just` to list them. The generate,
# update-targets and docs-serve recipes need the dev shell.

system := `nix eval --impure --raw --expr builtins.currentSystem`

default:
    @just --list

# Every flake check, or only the named ones, such as `just check bin-runs`.
check *names:
    #!/usr/bin/env bash
    set -euo pipefail
    if [[ -z "{{ names }}" ]]; then
        nix flake check
    else
        for name in {{ names }}; do
            nix build --no-link -L ".#checks.{{ system }}.$name"
        done
    fi

# The names of the flake checks, optionally only those containing a word.
checks word="":
    @nix eval --json .#checks.{{ system }} --apply builtins.attrNames | jq -r '.[]' | grep -F -- "{{ word }}"

# Regenerate every Cargo.nix in the repository. `just generate --check` only checks them.
generate *args:
    generate-all {{ args }}

# Rewrite nix/toolchain/targets.nix from nixpkgs' rustc.
update-targets:
    update-targets

# Build the book and print where it is.
docs:
    nix build .#docs -o result-docs
    @echo "result-docs/index.html"

# Build the book and serve it at http://localhost:8080. Rerun after edits.
docs-serve: docs
    miniserve --index index.html result-docs

# Format every file with dprint, as `nix fmt` does.
fmt:
    nix fmt
