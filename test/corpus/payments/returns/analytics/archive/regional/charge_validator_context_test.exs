defmodule Corpus.Payments.Returns.Analytics.Archive.Regional.ChargeValidator.ContextTest do
  use ExUnit.Case, async: true

  alias Corpus.Payments.Returns.Analytics.Archive.Regional.ChargeValidator.{
    Batch,
    Context,
    Export,
    Schema
  }

  test "validates the batch and exports the selected records" do
    attrs = Corpus.Fixtures.attrs("charge_key")
    entries = [{:skip, %{}}, {:queued, attrs}]
    assert {:ok, [%Schema{} = record]} = Batch.replay(entries, :queued)
    assert Export.export(record, %{}).key == attrs["charge_key"]
    assert %Ecto.Query{} = Context.search(record.charge_key, 0)
    operation = {:queued, 0}
    assert [{^operation, _}] = Batch.transaction(entries, :queued) |> Ecto.Multi.to_list()
  end

  test "propagates failed events and reads generated fields" do
    assert {:error, :invalid} = Context.dispatch_event({:error, :invalid})
    record = Map.new([{:route_hint, 7}])
    assert Context.hints(record) == record
  end
end
