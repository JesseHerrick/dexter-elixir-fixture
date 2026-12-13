defmodule Corpus.Catalog.Ledger.Inventory.Operations.Regional.ShipmentClient.Context do
  use Corpus.Catalog.Ledger.Inventory.Operations.Regional.ShipmentClient.Tagged, tag: :pending
  alias Corpus.Catalog.Ledger.Inventory.Operations.Regional.ShipmentClient.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_shipment_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:claim_hint, fetch_claim_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:entry_hint, fetch_entry_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.shipment_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
