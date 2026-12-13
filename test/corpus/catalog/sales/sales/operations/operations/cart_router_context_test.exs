defmodule Corpus.Catalog.Sales.Sales.Operations.Operations.CartRouter.ContextTest do
  use ExUnit.Case, async: true

  alias Corpus.Catalog.Sales.Sales.Operations.Operations.CartRouter.{
    Batch,
    Context,
    Export,
    Schema
  }

  test "validates the batch and exports the selected records" do
    attrs = Corpus.Fixtures.attrs("cart_key")
    entries = [{:skip, %{}}, {:queued, attrs}]
    assert {:ok, [%Schema{} = record]} = Batch.replay(entries, :queued)
    assert Export.export(record, %{}).key == attrs["cart_key"]
    assert %Ecto.Query{} = Context.search(record.cart_key, 0)
    operation = {:queued, 0}
    assert [{^operation, _}] = Batch.transaction(entries, :queued) |> Ecto.Multi.to_list()
  end

  test "propagates failed events and reads generated fields" do
    assert {:error, :invalid} = Context.dispatch_event({:error, :invalid})
    record = Map.new([{:credit_hint, 7}])
    assert Context.hints(record) == record
  end
end
