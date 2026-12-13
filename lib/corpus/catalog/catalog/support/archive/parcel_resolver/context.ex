defmodule Corpus.Catalog.Catalog.Support.Archive.ParcelResolver.Context do
  use Corpus.Catalog.Catalog.Support.Archive.ParcelResolver.Tagged, tag: :queued
  alias Corpus.Catalog.Catalog.Support.Archive.ParcelResolver.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_parcel_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:order_hint, fetch_order_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:claim_hint, fetch_claim_hint(record)}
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
