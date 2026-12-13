defmodule Corpus.Orders.Events.Operations.Archive.RecordStore.Context do
  use Corpus.Orders.Events.Operations.Archive.RecordStore.Tagged, tag: :pending
  alias Corpus.Orders.Events.Operations.Archive.RecordStore.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_record_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:shipment_hint, fetch_shipment_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)}
        ],
        into: %{},
        do: {key, value}
  end

  def submit(attrs), do: dispatch_event({:ok, attrs})

  def dispatch_event(event) do
    dispatch event do
      fn input ->
        with {:ok, record} <-
               Schema.changeset(%Schema{}, input) |> Ecto.Changeset.apply_action(:insert),
             {:ok, result} <- Resource.create_record(record.record_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
