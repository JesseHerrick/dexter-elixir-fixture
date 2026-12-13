defmodule Corpus.Catalog.Billing.Ledger.StockClient.Context do
  use Corpus.Catalog.Billing.Ledger.StockClient.Tagged, tag: :pending
  alias Corpus.Catalog.Billing.Ledger.StockClient.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_stock_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:quote_hint, fetch_quote_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.stock_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
