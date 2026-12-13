defmodule Corpus.Catalog.Payments.Payments.Operations.Archive.AddressEncoder.ContextTest do
  use ExUnit.Case, async: true

  alias Corpus.Catalog.Payments.Payments.Operations.Archive.AddressEncoder.{
    Batch,
    Context,
    Export,
    Schema
  }

  test "validates the batch and exports the selected records" do
    attrs = Corpus.Fixtures.attrs("address_key")
    entries = [{:skip, %{}}, {:queued, attrs}]
    assert {:ok, [%Schema{} = record]} = Batch.replay(entries, :queued)
    assert Export.export(record, %{}).key == attrs["address_key"]
    assert %Ecto.Query{} = Context.search(record.address_key, 0)
    operation = {:queued, 0}
    assert [{^operation, _}] = Batch.transaction(entries, :queued) |> Ecto.Multi.to_list()
  end

  test "propagates failed events and reads generated fields" do
    assert {:error, :invalid} = Context.dispatch_event({:error, :invalid})
    record = Map.new([{:route_hint, 7}])
    assert Context.hints(record) == record
  end
end
