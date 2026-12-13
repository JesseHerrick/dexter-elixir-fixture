defmodule Corpus.Catalog.Shipping.Routing.Operations.ShipmentFilter.Context do
  use Corpus.Catalog.Shipping.Routing.Operations.ShipmentFilter.Tagged, tag: :queued
  alias Corpus.Catalog.Shipping.Routing.Operations.ShipmentFilter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_shipment_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:quote_hint, fetch_quote_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:account_hint, fetch_account_hint(record)}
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
