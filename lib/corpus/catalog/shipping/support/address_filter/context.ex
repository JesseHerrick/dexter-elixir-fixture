defmodule Corpus.Catalog.Shipping.Support.AddressFilter.Context do
  use Corpus.Catalog.Shipping.Support.AddressFilter.Tagged, tag: :queued
  alias Corpus.Catalog.Shipping.Support.AddressFilter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_address_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:charge_hint, fetch_charge_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:order_hint, fetch_order_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.address_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
