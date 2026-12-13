defmodule Corpus.Catalog.Inventory.Billing.Shared.ParcelWriter.Context do
  use Corpus.Catalog.Inventory.Billing.Shared.ParcelWriter.Tagged, tag: :queued
  alias Corpus.Catalog.Inventory.Billing.Shared.ParcelWriter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_parcel_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:entry_hint, fetch_entry_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.parcel_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
