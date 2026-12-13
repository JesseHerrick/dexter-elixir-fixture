# Dexter Elixir fixture

This repository is a fixed Phoenix API project for measuring Dexter indexing, navigation and editing. The initial snapshot uses the Dexter benchmark generator's application mode with seed 67 and 100,019 Elixir source files, plus four hand-written test files. The scaffold comes from Phoenix 1.8.3. The repository includes its own dependency lockfile.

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

## Running Elixir tests

Use `mix deps.get` and `mix test` to build and run the application. Even an individual test path requires compiling the application's 80,000-plus library files. For a quicker smoke test, the Dexter generator can build a smaller project with the same templates.
