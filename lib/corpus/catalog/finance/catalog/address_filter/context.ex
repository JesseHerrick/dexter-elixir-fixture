defmodule Corpus.Catalog.Finance.Catalog.AddressFilter.Context do
  use Corpus.Catalog.Finance.Catalog.AddressFilter.Tagged, tag: :queued
  alias Corpus.Catalog.Finance.Catalog.AddressFilter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_address_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:address_hint, fetch_address_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:batch_hint, fetch_batch_hint(record)}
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
