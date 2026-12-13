defmodule Corpus.Pricing.Catalog.Internal.Internal.StockMapper.Context do
  use Corpus.Pricing.Catalog.Internal.Internal.StockMapper.Tagged, tag: :pending
  alias Corpus.Pricing.Catalog.Internal.Internal.StockMapper.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_stock_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:budget_hint, fetch_budget_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:charge_hint, fetch_charge_hint(record)}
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
