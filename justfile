default:
    @just --list

fmt:
    cargo fmt

build:
    cargo build

lint:
    cargo clippy --all-targets -- -D warnings

test:
    cargo test

clean:
    cargo clean

git-hooks:
    @echo "Installing git hooks..."
    @cp -r .hooks/* .git/hooks/
    @chmod +x .git/hooks/*
    @echo "Done."
