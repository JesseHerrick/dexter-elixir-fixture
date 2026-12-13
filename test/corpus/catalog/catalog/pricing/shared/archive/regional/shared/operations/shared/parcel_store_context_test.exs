defmodule Corpus.Catalog.Catalog.Pricing.Shared.Archive.Regional.Shared.Operations.Shared.ParcelStore.ContextTest do
  use ExUnit.Case, async: true

  alias Corpus.Catalog.Catalog.Pricing.Shared.Archive.Regional.Shared.Operations.Shared.ParcelStore.{
    Batch,
    Context,
    Export,
    Schema
  }

  test "validates the batch and exports the selected records" do
    attrs = Corpus.Fixtures.attrs("parcel_key")
    entries = [{:skip, %{}}, {:draft, attrs}]
    assert {:ok, [%Schema{} = record]} = Batch.replay(entries, :draft)
    assert Export.export(record, %{}).key == attrs["parcel_key"]
    assert %Ecto.Query{} = Context.search(record.parcel_key, 0)
    operation = {:draft, 0}
    assert [{^operation, _}] = Batch.transaction(entries, :draft) |> Ecto.Multi.to_list()
  end

  test "propagates failed events and reads generated fields" do
    assert {:error, :invalid} = Context.dispatch_event({:error, :invalid})
    record = Map.new([{:batch_hint, 7}])
    assert Context.hints(record) == record
  end
end
