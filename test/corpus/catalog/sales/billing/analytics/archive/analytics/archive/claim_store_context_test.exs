defmodule Corpus.Catalog.Sales.Billing.Analytics.Archive.Analytics.Archive.ClaimStore.ContextTest do
  use ExUnit.Case, async: true

  alias Corpus.Catalog.Sales.Billing.Analytics.Archive.Analytics.Archive.ClaimStore.{
    Batch,
    Context,
    Export,
    Schema
  }

  test "validates the batch and exports the selected records" do
    attrs = Corpus.Fixtures.attrs("claim_key")
    entries = [{:skip, %{}}, {:pending, attrs}]
    assert {:ok, [%Schema{} = record]} = Batch.replay(entries, :pending)
    assert Export.export(record, %{}).key == attrs["claim_key"]
    assert %Ecto.Query{} = Context.search(record.claim_key, 0)
    operation = {:pending, 0}
    assert [{^operation, _}] = Batch.transaction(entries, :pending) |> Ecto.Multi.to_list()
  end

  test "propagates failed events and reads generated fields" do
    assert {:error, :invalid} = Context.dispatch_event({:error, :invalid})
    record = Map.new([{:shipment_hint, 7}])
    assert Context.hints(record) == record
  end
end
