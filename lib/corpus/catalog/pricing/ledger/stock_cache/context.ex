defmodule Corpus.Catalog.Pricing.Ledger.StockCache.Context do
  use Corpus.Catalog.Pricing.Ledger.StockCache.Tagged, tag: :draft
  alias Corpus.Catalog.Pricing.Ledger.StockCache.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_stock_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:shipment_hint, fetch_shipment_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:address_hint, fetch_address_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.stock_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
