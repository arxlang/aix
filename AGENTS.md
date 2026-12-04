# Working on AIX

AIX owns the `.aix` lexer, parser, CLI, and examples in this repository. It
emits ASTx and delegates analysis, LLVM generation, and native linking to IRx.
The distribution is `airx`, the Python import and console command are `aix`, and
compatible compiler dependency versions are pinned in `pyproject.toml`.

Use Python 3.14 for local checks. CI covers 3.11 through 3.14. Run
`poetry run makim aix.ci` when changing the frontend and
`poetry run makim all.wheel-smoke` when changing packaging. Update the manifest,
parser tests, examples, and docs together for syntax changes.

Before every push and before opening or updating a PR, stage new files and run
`poetry run makim all.lint` from the repository root. Review hook edits, fix
failures, and rerun all hooks on all files until the final tree passes. Use
Conventional Commit PR titles and report which checks passed.
