defmodule Corpus.Catalog.Billing.Orders.Archive.Operations.Shared.OrderEncoder.ContextTest do
  use ExUnit.Case, async: true

  alias Corpus.Catalog.Billing.Orders.Archive.Operations.Shared.OrderEncoder.{
    Batch,
    Context,
    Export,
    Schema
  }

  test "validates the batch and exports the selected records" do
    attrs = Corpus.Fixtures.attrs("order_key")
    entries = [{:skip, %{}}, {:pending, attrs}]
    assert {:ok, [%Schema{} = record]} = Batch.replay(entries, :pending)
    assert Export.export(record, %{}).key == attrs["order_key"]
    assert %Ecto.Query{} = Context.search(record.order_key, 0)
    operation = {:pending, 0}
    assert [{^operation, _}] = Batch.transaction(entries, :pending) |> Ecto.Multi.to_list()
  end

  test "propagates failed events and reads generated fields" do
    assert {:error, :invalid} = Context.dispatch_event({:error, :invalid})
    record = Map.new([{:item_hint, 7}])
    assert Context.hints(record) == record
  end
end
