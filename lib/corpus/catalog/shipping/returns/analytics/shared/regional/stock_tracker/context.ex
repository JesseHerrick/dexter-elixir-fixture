defmodule Corpus.Catalog.Shipping.Returns.Analytics.Shared.Regional.StockTracker.Context do
  use Corpus.Catalog.Shipping.Returns.Analytics.Shared.Regional.StockTracker.Tagged, tag: :queued
  alias Corpus.Catalog.Shipping.Returns.Analytics.Shared.Regional.StockTracker.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_stock_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:shipment_hint, fetch_shipment_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:budget_hint, fetch_budget_hint(record)}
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
