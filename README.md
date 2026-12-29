# Dexter Elixir fixture

This is a synthetic Phoenix API corpus with over 100,000 Elixir source and test files, built for benchmarking Dexter, other language servers, and the Elixir compiler. Full compilation on OTP 29.2 requires raised module and export table limits.

## Benchmarking

From the repository root, run the same Dexter binary against the same Git revision for comparable measurements. The initial source benchmark works directly from a checkout.

```sh
git rev-parse HEAD
dexter init --force --profile
dexter lookup Corpus.Catalog.Shared.TicketReader.Context submit
dexter references Corpus.Catalog.Shared.TicketReader.Context submit
```

Dexter can also index the local Elixir standard library and downloaded dependencies. Keep the local toolchain and dependency state consistent across measurements.

## Navigation examples

- Follow a [controller test](test/corpus_web/controllers/catalog/shared/ticket_reader_controller_test.exs) through the [Phoenix endpoint](lib/corpus_web/endpoint.ex), [API router](lib/corpus_web/router.ex), [20,000 generated routes](lib/corpus_web/routes.ex) and [controller](lib/corpus_web/controllers/catalog/shared/ticket_reader_controller.ex).
- The [ticket context](lib/corpus/catalog/shared/ticket_reader/context.ex) uses a [macro provider](lib/corpus/catalog/shared/ticket_reader/macros.ex), an Ecto changeset and the Ash resource's generated functions. Its ETS data layer runs in memory.
- The [worker test](test/corpus/workers/catalog/shared/ticket_reader_processor_test.exs) verifies message ordering and retention. The [integration test](test/integration/catalog/record_isolation_test.exs) follows a shared external key across two domains.

## Module scope and rename

[The standalone scope fixture](benchmarks/module_scope.exs) defines two functions named `submit/1`. Each module gets a different tag from `use`. Run its two ExUnit checks without compiling the Phoenix application.

```sh
elixir benchmarks/module_scope.exs
```

After indexing, use these queries as a check against the editor.

```sh
dexter lookup Corpus.Navigation.Dispatch submit
dexter references Corpus.Navigation.Dispatch submit
dexter lookup Corpus.Navigation.Dispatch.Preview submit
dexter references Corpus.Navigation.Dispatch.Preview submit
```

| Module | Definition | Local call | Split call |
| --- | ---: | ---: | ---: |
| `Corpus.Navigation.Dispatch` | 23 | 29 | 45 |
| `Corpus.Navigation.Dispatch.Preview` | 19 | 20 | 48 |

Start go-to-definition or rename on the function name at either call. Definition should land on the same row's declaration. A rename preview should edit exactly the three sites on that row. Keep the line breaks before and after the dot when editing this file. They exercise two different ways a remote call can span lines.

## Install the benchmark toolchain

For compilation benchmarks and the full test suite, use Elixir 1.20.5 and OTP 29.2 with the module and export table flags backported from [Erlang/OTP PR #11264](https://github.com/erlang/otp/pull/11264). Skip this setup if you only want to index the source.

Install [mise](https://mise.jdx.dev/) and the OTP build prerequisites:

- macOS: Xcode Command Line Tools and `brew install autoconf openssl@3`.
- Debian/Ubuntu: `sudo apt-get install build-essential autoconf libncurses-dev libssl-dev ca-certificates curl patch`.

Then run from the repository root:

```sh
mise trust
./scripts/bootstrap_otp.sh
mise install
mise exec -- elixir --version
mise exec -- mix local.hex --force
mise exec -- mix local.rebar --force
```

The bootstrap verifies the SHA-256 checksums of the upstream OTP tarball and patch, then builds OTP under `${XDG_DATA_HOME:-$HOME/.local/share}/dexter-elixir-fixture` and registers it as `erlang@29.2-large` in mise. If that version is already linked, the script verifies it instead of replacing it. Set `OTP_BUILD_JOBS=4` (or lower) to limit build parallelism.

## Compiling and testing the full corpus

Use `mise exec` so compilation and tests use the patched runtime and the VM flags in `mise.toml`. The backport raises the module and export limits. The separate [`+MIscs 2048` setting](https://www.erlang.org/doc/apps/erts/erts_alloc.html#special-flag-for-literal_alloc) reserves 2 GiB of virtual address space for literals. Loading the full suite in one VM can exhaust the default 1 GiB during ExUnit.

```sh
export MIX_ENV=test
mise exec -- mix deps.get --check-locked
mise exec -- mix deps.compile
mise exec -- mix compile --warnings-as-errors
mise exec -- mix test --warnings-as-errors
```

Dependency compilation is separate: locked third-party packages may emit warnings even when fixture compilation is clean. For a cold fixture compile benchmark, run `mix clean` after compiling the dependencies and time `mix compile --warnings-as-errors` separately from the tests. Record the revision, toolchain, VM flags, and Mix environment with results. Even running one test file requires compiling the full application first.

## Smoke test and CI

On pushes and pull requests, CI checks formatting across the entire corpus and runs the standalone navigation script. It also extracts the checked-in `/api/v0` router shard, its 64 features and tests, and the schemas those features reference. This smaller project runs on stock OTP and checks real HTTP routing, Ash ETS persistence, and the hand-written tests.

To verify the entire application on GitHub, run **Full corpus** manually from the Actions tab. It uses patched OTP and saves the toolchain cache before compiling the fixture, so a failed full build does not require rebuilding OTP on the next run.

Both workflows cache OTP, Elixir, Hex, Rebar, and downloaded Hex packages. They do not cache `_build`: the application under test is compiled from scratch each run.

To run the same application check locally with stock OTP 29.2 and Elixir 1.20.5, leave `ERL_FLAGS` unset and run:

```sh
smoke="$(mktemp -d)/corpus-smoke"
python3 scripts/smoke_fixture.py "$smoke"
cd "$smoke"
export MIX_ENV=test
mix deps.get --check-locked
mix deps.compile
mix compile --warnings-as-errors
mix test --warnings-as-errors
```

## License

The fixture is [MIT licensed](LICENSE). The [third-party notice](NOTICE) covers the Phoenix scaffold.
