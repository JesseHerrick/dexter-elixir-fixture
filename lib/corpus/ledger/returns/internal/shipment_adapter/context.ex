defmodule Corpus.Ledger.Returns.Internal.ShipmentAdapter.Context do
  use Corpus.Ledger.Returns.Internal.ShipmentAdapter.Tagged, tag: :draft
  alias Corpus.Ledger.Returns.Internal.ShipmentAdapter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_shipment_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:claim_hint, fetch_claim_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:charge_hint, fetch_charge_hint(record)}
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
