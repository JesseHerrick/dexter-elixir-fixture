defmodule Corpus.Catalog.Orders.Catalog.Analytics.ShipmentFilter.Context do
  use Corpus.Catalog.Orders.Catalog.Analytics.ShipmentFilter.Tagged, tag: :pending
  alias Corpus.Catalog.Orders.Catalog.Analytics.ShipmentFilter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_shipment_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:order_hint, fetch_order_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)}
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
