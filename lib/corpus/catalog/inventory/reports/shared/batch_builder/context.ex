defmodule Corpus.Catalog.Inventory.Reports.Shared.BatchBuilder.Context do
  use Corpus.Catalog.Inventory.Reports.Shared.BatchBuilder.Tagged, tag: :pending
  alias Corpus.Catalog.Inventory.Reports.Shared.BatchBuilder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_batch_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:order_hint, fetch_order_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.batch_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
