defmodule Corpus.Dispatch.Returns.Analytics.Archive.Operations.Regional.EntryHandler.ContextTest do
  use ExUnit.Case, async: true

  alias Corpus.Dispatch.Returns.Analytics.Archive.Operations.Regional.EntryHandler.{
    Batch,
    Context,
    Export,
    Schema
  }

  test "validates the batch and exports the selected records" do
    attrs = Corpus.Fixtures.attrs("entry_key")
    entries = [{:skip, %{}}, {:draft, attrs}]
    assert {:ok, [%Schema{} = record]} = Batch.replay(entries, :draft)
    assert Export.export(record, %{}).key == attrs["entry_key"]
    assert %Ecto.Query{} = Context.search(record.entry_key, 0)
    operation = {:draft, 0}
    assert [{^operation, _}] = Batch.transaction(entries, :draft) |> Ecto.Multi.to_list()
  end

  test "propagates failed events and reads generated fields" do
    assert {:error, :invalid} = Context.dispatch_event({:error, :invalid})
    record = Map.new([{:item_hint, 7}])
    assert Context.hints(record) == record
  end
end
