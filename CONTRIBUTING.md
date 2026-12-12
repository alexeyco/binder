# Contributing

## Proposing a change

Open a pull request that explains the purpose and scope of the change and
follows the pull request template.

## Branch naming

Use `type/<kebab-desc>` for branch names, with a type of `feat`, `fix`, `docs`,
`refactor`, `test`, or `chore`.

## Commit messages

Write the subject in the past tense, for example
`Allowed ':' in error messages`. Keep the subject under 72 characters and write
no description body.

## Validation

Run `make check` before opening a pull request:

```sh
make check
```

It runs `go vet` and `go test ./...`, and verifies the Markdown formatting.
`make bench` runs the benchmarks. The repository has no CI: `.travis.yml` is a
legacy configuration and `.github/` holds only the pull request template.
