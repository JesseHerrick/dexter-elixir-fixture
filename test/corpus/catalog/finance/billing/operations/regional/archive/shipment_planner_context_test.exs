defmodule Corpus.Catalog.Finance.Billing.Operations.Regional.Archive.ShipmentPlanner.ContextTest do
  use ExUnit.Case, async: true

  alias Corpus.Catalog.Finance.Billing.Operations.Regional.Archive.ShipmentPlanner.{
    Batch,
    Context,
    Export,
    Schema
  }

  test "validates the batch and exports the selected records" do
    attrs = Corpus.Fixtures.attrs("shipment_key")
    entries = [{:skip, %{}}, {:draft, attrs}]
    assert {:ok, [%Schema{} = record]} = Batch.replay(entries, :draft)
    assert Export.export(record, %{}).key == attrs["shipment_key"]
    assert %Ecto.Query{} = Context.search(record.shipment_key, 0)
    operation = {:draft, 0}
    assert [{^operation, _}] = Batch.transaction(entries, :draft) |> Ecto.Multi.to_list()
  end

  test "propagates failed events and reads generated fields" do
    assert {:error, :invalid} = Context.dispatch_event({:error, :invalid})
    record = Map.new([{:charge_hint, 7}])
    assert Context.hints(record) == record
  end
end
