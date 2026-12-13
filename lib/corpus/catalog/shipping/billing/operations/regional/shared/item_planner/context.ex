defmodule Corpus.Catalog.Shipping.Billing.Operations.Regional.Shared.ItemPlanner.Context do
  use Corpus.Catalog.Shipping.Billing.Operations.Regional.Shared.ItemPlanner.Tagged, tag: :pending
  alias Corpus.Catalog.Shipping.Billing.Operations.Regional.Shared.ItemPlanner.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_item_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:batch_hint, fetch_batch_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.item_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
