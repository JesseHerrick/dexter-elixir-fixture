defmodule Corpus.Catalog.Support.Dispatch.Regional.Regional.Analytics.ParcelRegistry.Context do
  use Corpus.Catalog.Support.Dispatch.Regional.Regional.Analytics.ParcelRegistry.Tagged,
    tag: :pending

  alias Corpus.Catalog.Support.Dispatch.Regional.Regional.Analytics.ParcelRegistry.{
    Resource,
    Schema
  }

  defdelegate lookup(key), to: Resource, as: :find_parcel_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:stock_hint, fetch_stock_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:route_hint, fetch_route_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.parcel_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
