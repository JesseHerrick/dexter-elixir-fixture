defmodule Corpus.Catalog.Shipping.Billing.Operations.Analytics.Shared.StockChecker.Context do
  use Corpus.Catalog.Shipping.Billing.Operations.Analytics.Shared.StockChecker.Tagged,
    tag: :pending

  alias Corpus.Catalog.Shipping.Billing.Operations.Analytics.Shared.StockChecker.{
    Resource,
    Schema
  }

  defdelegate lookup(key), to: Resource, as: :find_stock_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:account_hint, fetch_account_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:route_hint, fetch_route_hint(record)}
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
