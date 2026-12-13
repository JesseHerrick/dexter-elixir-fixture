defmodule Corpus.Catalog.Pricing.Reports.Internal.CartRegistry.Context do
  use Corpus.Catalog.Pricing.Reports.Internal.CartRegistry.Tagged, tag: :draft
  alias Corpus.Catalog.Pricing.Reports.Internal.CartRegistry.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_cart_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:claim_hint, fetch_claim_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.cart_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
