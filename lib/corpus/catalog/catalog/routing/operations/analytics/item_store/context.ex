defmodule Corpus.Catalog.Catalog.Routing.Operations.Analytics.ItemStore.Context do
  use Corpus.Catalog.Catalog.Routing.Operations.Analytics.ItemStore.Tagged, tag: :draft
  alias Corpus.Catalog.Catalog.Routing.Operations.Analytics.ItemStore.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_item_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:entry_hint, fetch_entry_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)}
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
