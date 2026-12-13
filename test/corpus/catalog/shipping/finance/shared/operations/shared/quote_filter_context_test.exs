defmodule Corpus.Catalog.Shipping.Finance.Shared.Operations.Shared.QuoteFilter.ContextTest do
  use ExUnit.Case, async: true

  alias Corpus.Catalog.Shipping.Finance.Shared.Operations.Shared.QuoteFilter.{
    Batch,
    Context,
    Export,
    Schema
  }

  test "validates the batch and exports the selected records" do
    attrs = Corpus.Fixtures.attrs("quote_key")
    entries = [{:skip, %{}}, {:pending, attrs}]
    assert {:ok, [%Schema{} = record]} = Batch.replay(entries, :pending)
    assert Export.export(record, %{}).key == attrs["quote_key"]
    assert %Ecto.Query{} = Context.search(record.quote_key, 0)
    operation = {:pending, 0}
    assert [{^operation, _}] = Batch.transaction(entries, :pending) |> Ecto.Multi.to_list()
  end

  test "propagates failed events and reads generated fields" do
    assert {:error, :invalid} = Context.dispatch_event({:error, :invalid})
    record = Map.new([{:address_hint, 7}])
    assert Context.hints(record) == record
  end
end
