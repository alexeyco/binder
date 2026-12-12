# binder

A high-level Go to Lua binder on top of
[gopher-lua](https://github.com/yuin/gopher-lua). Usage is in
[README.md](README.md); the contributor workflow is in
[CONTRIBUTING.md](CONTRIBUTING.md).

## Working in this repository

- The module targets Go 1.18 (`go.mod`); the dependencies are `gopher-lua`,
  `chroma`, and `fatih/color`.
- `_example/` holds the example programs. `./...` skips it, so build or test an
  example by its path.
- `Error.png` is shown from the `master` branch by its raw URL in the README;
  keep it at the repository root.
- `ExampleBinder_Func` in `doc_test.go` repeats the README function example;
  change both together.

## Checks

- Run `make check` before reporting a change as verified. It runs `make lint`
  (`go vet`), `make test` (`go test ./...`), and `make format-check`. There is
  no CI: `.travis.yml` is a legacy configuration.
- `make bench` runs the benchmarks; run it before and after a performance change
  and report both numbers.

## Git boundaries

- Commit, push, and tag only on the user's explicit request.
