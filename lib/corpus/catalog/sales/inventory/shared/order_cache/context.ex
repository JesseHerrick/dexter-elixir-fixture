defmodule Corpus.Catalog.Sales.Inventory.Shared.OrderCache.Context do
  use Corpus.Catalog.Sales.Inventory.Shared.OrderCache.Tagged, tag: :pending
  alias Corpus.Catalog.Sales.Inventory.Shared.OrderCache.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_order_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:item_hint, fetch_item_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:stock_hint, fetch_stock_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.order_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
