defmodule Corpus.Catalog.Sales.Pricing.Shared.Analytics.ClaimTracker.Context do
  use Corpus.Catalog.Sales.Pricing.Shared.Analytics.ClaimTracker.Tagged, tag: :draft
  alias Corpus.Catalog.Sales.Pricing.Shared.Analytics.ClaimTracker.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_claim_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:receipt_hint, fetch_receipt_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:item_hint, fetch_item_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.claim_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
