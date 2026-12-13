defmodule Corpus.Catalog.Orders.Reports.BudgetRegistry.Context do
  use Corpus.Catalog.Orders.Reports.BudgetRegistry.Tagged, tag: :queued
  alias Corpus.Catalog.Orders.Reports.BudgetRegistry.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_budget_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:batch_hint, fetch_batch_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:route_hint, fetch_route_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.budget_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
