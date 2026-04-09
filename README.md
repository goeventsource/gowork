# gowork

**Developer workspace** for the [goeventsource](https://github.com/goeventsource) ecosystem. Clone once, get every module in one tree with full cross-module IDE support via `[go.work](https://go.dev/ref/mod#workspaces)`.

## Quick start

```bash
git clone --recurse-submodules https://github.com/goeventsource/gowork.git
cd gowork
```

If you already cloned without `--recurse-submodules`:

```bash
git submodule update --init --recursive
```

Open the `gowork/` directory in your editor. The `go.work` file tells the Go toolchain to resolve all org modules locally, so **Go to Definition**, **Find References**, and refactors work across module boundaries out of the box.

## What you get

```
gowork/
├── go.work
├── Makefile
├── goeventsource/    ← github.com/goeventsource/goeventsource
├── inmemory/         ← github.com/goeventsource/inmemory
├── pgx/              ← github.com/goeventsource/pgx
├── opentelemetry/    ← github.com/goeventsource/opentelemetry
└── example-banking/  ← github.com/goeventsource/example-banking
```

Each subdirectory is a **git submodule** pointing at the corresponding GitHub repository.

## Makefile

The Makefile provides shortcuts for common cross-module operations:

```bash
# Commit all changed submodules with the same message
MESSAGE="feat: add streaming support" make cross-commit

# Push all submodules to their remotes
make cross-push

# See which submodules have uncommitted changes
make cross-status

# Run tests across all modules
make test

# Update all submodules to latest main
make update
```

## Run tests across all modules

```bash
make test
```

Or test a single module:

```bash
go test ./pgx/...
```

## Contributing

Each submodule is a standalone git repo. You can work across all of them in one editor session:

1. Make changes in any submodule directories.
2. Commit all at once: `MESSAGE="feat: my change" make cross-commit`
3. Push all at once: `make cross-push`
4. Open PRs on individual repos as needed.

For single-module contributions, `cd` into that submodule and use git directly.

After upstream merges, pull updates with:

```bash
make update
```

## Modules included


| Submodule         | Repository                                                                        | Role                                |
| ----------------- | --------------------------------------------------------------------------------- | ----------------------------------- |
| `goeventsource`   | [goeventsource/goeventsource](https://github.com/goeventsource/goeventsource)     | Core interfaces, aggregates, codecs |
| `inmemory`        | [goeventsource/inmemory](https://github.com/goeventsource/inmemory)               | In-process store for tests          |
| `pgx`             | [goeventsource/pgx](https://github.com/goeventsource/pgx)                         | PostgreSQL persistence              |
| `opentelemetry`   | [goeventsource/opentelemetry](https://github.com/goeventsource/opentelemetry)     | OpenTelemetry trace decorators      |
| `example-banking` | [goeventsource/example-banking](https://github.com/goeventsource/example-banking) | Reference banking app               |


