# Dexter Elixir fixture

This is a synthetic Phoenix API corpus for benchmarking Dexter, other language servers, and the Elixir compiler at the scale of a large Elixir application.

The initial snapshot used the Dexter benchmark generator's application mode with seed 67 and a target of 100,019 Elixir source files. The application features come from generator templates, the scaffold comes from Phoenix 1.8.3, and the sample records are synthetic. File, route, and test counts describe this fixture.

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

## Compiling and testing the full corpus

Full compilation deliberately requires a patched Erlang/OTP build with raised module and export table limits. The reference toolchain is Elixir 1.20.5 on patched OTP 29.2. The VM flags below are understood by that patch, not by stock OTP. Source-only indexing does not require the patch.

```sh
export ERL_FLAGS='+zmml 262144 +zmel 4194304'
export MIX_ENV=test
mix deps.get --check-locked
mix deps.compile
mix compile --warnings-as-errors
mix test --warnings-as-errors
```

Dependency compilation is separate: locked third-party packages may emit warnings even when fixture compilation is clean. For a cold fixture compile benchmark, run `mix clean` after compiling the dependencies and time `mix compile --warnings-as-errors` separately from the tests. Record the revision, toolchain, VM flags, and Mix environment with results. Even running one test file requires compiling the full application first.

## Smoke test and CI

CI checks formatting across the entire corpus and runs the standalone navigation script. It also extracts the checked-in `/api/v0` router shard, its 64 features and tests, and the schemas those features reference. This smaller project runs on stock OTP and checks real HTTP routing, Ash ETS persistence, and the hand-written tests, but does not replace a full-scale compile and test run.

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
