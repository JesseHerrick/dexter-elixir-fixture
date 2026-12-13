defmodule Corpus.Catalog.Pricing.Shipping.Shared.StockHandler.Context do
  use Corpus.Catalog.Pricing.Shipping.Shared.StockHandler.Tagged, tag: :queued
  alias Corpus.Catalog.Pricing.Shipping.Shared.StockHandler.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_stock_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:credit_hint, fetch_credit_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:quote_hint, fetch_quote_hint(record)}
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
