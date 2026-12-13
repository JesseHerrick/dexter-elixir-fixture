defmodule Corpus.Catalog.Dispatch.Pricing.Operations.AddressHandler.Context do
  use Corpus.Catalog.Dispatch.Pricing.Operations.AddressHandler.Tagged, tag: :queued
  alias Corpus.Catalog.Dispatch.Pricing.Operations.AddressHandler.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_address_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:parcel_hint, fetch_parcel_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.address_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
