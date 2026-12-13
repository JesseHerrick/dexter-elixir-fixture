defmodule Corpus.Catalog.Sales.Payments.Regional.Operations.Operations.EntryRouter.ContextTest do
  use ExUnit.Case, async: true

  alias Corpus.Catalog.Sales.Payments.Regional.Operations.Operations.EntryRouter.{
    Batch,
    Context,
    Export,
    Schema
  }

  test "validates the batch and exports the selected records" do
    attrs = Corpus.Fixtures.attrs("entry_key")
    entries = [{:skip, %{}}, {:pending, attrs}]
    assert {:ok, [%Schema{} = record]} = Batch.replay(entries, :pending)
    assert Export.export(record, %{}).key == attrs["entry_key"]
    assert %Ecto.Query{} = Context.search(record.entry_key, 0)
    operation = {:pending, 0}
    assert [{^operation, _}] = Batch.transaction(entries, :pending) |> Ecto.Multi.to_list()
  end

  test "propagates failed events and reads generated fields" do
    assert {:error, :invalid} = Context.dispatch_event({:error, :invalid})
    record = Map.new([{:account_hint, 7}])
    assert Context.hints(record) == record
  end
end
