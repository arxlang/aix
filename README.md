# AIX

AIX is a toy symbolic-language experiment built for fun on top of ASTx and IRx.
It is not a primary ArxLang product or a stability commitment.

- PyPI distribution: `airx`
- Python import: `aix`
- CLI command: `aix`
- Source extension: `.aix`

> Status: toy project. The lexer, limited parser, CLI inspection modes, and IRx
> handoff work for the documented subset. The grammar can change freely.

## Install and inspect

```bash
pip install airx
aix --help
aix --show-tokens program.aix
aix --show-ast program.aix
aix --show-llvm-ir program.aix
aix --run program.aix
```

## Toy syntax

```aix
∴ fib ⟦ n:ℕ ⟧ → ℕ
  ⊢ n ≤ 1 ⇒ n
  ⊢ fib⟦n - 1⟧ + fib⟦n - 2⟧
∎

∴ main ⟦⟧ → ∅
  ⟣ fib⟦10⟧
∎
```

Implemented forms:

- `∴` function and constant definitions
- `⟦...⟧` parameters and calls
- `→` return types
- `⊢ expr` return and `⊢ condition ⇒ expr` conditional return
- `⌁ name:T ≔ expr` local bindings
- `⟣ expr` output through the existing print node
- `∎` blocks and compact `{...}` / `;` layout
- `κ⟦...⟧` metadata parsing (ignored after parsing)
- Unicode identifiers, scalar literals, arithmetic, and comparisons

Reserved APL-inspired operators such as `⍴`, `⍳`, `¨`, `↑`, `↓`, `⍋`, and `⍒`
are tokenized but rejected until semantics and backend mappings exist.

## Scope

AIX maps its small supported subset to ASTx and relies on IRx for semantics and
LLVM. It does not expose Arx imports, classes, templates, Tensors, DataFrames,
RecordBatches, or other Arrow-backed language types. There is no committed
feature roadmap.

See the [language reference](docs/index.md), [examples](docs/examples.md), and
[grammar](docs/grammar.md).

## Development

Use Python 3.11–3.14, Poetry 2.5, ShellCheck, and Clang on your path. From this
checkout run:

```bash
poetry install
poetry run makim aix.ci
poetry run makim all.lint
poetry run makim all.wheel-smoke
poetry run makim docs.build
```

The `Release` workflow previews changes on pull requests. Manual dispatch on
`main` publishes `airx` using the repository's `PYPI_TOKEN`. Versioning
continues from the last monorepo release, `1.34.0`. Update the ASTx and IRx pins
explicitly when adopting a new compiler release. The `Documentation` workflow
builds on pull requests and deploys on manual dispatch from `main` when GitHub
Pages is configured for GitHub Actions.

## License and provenance

The package and shared infrastructure were extracted from
[arxlang/arx](https://github.com/arxlang/arx/tree/1290cd13f9f2a970c8d54999db6849ee8bcfe0de/packages/aix)
under [Apache-2.0](LICENSE-APACHE). The [original repository license](LICENSE)
is BSD-3-Clause.
