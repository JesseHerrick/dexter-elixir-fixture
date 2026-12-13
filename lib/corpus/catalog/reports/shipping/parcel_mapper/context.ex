defmodule Corpus.Catalog.Reports.Shipping.ParcelMapper.Context do
  use Corpus.Catalog.Reports.Shipping.ParcelMapper.Tagged, tag: :queued
  alias Corpus.Catalog.Reports.Shipping.ParcelMapper.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_parcel_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:receipt_hint, fetch_receipt_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:cart_hint, fetch_cart_hint(record)}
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
