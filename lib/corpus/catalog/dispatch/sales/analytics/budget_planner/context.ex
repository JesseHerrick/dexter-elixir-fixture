defmodule Corpus.Catalog.Dispatch.Sales.Analytics.BudgetPlanner.Context do
  use Corpus.Catalog.Dispatch.Sales.Analytics.BudgetPlanner.Tagged, tag: :draft
  alias Corpus.Catalog.Dispatch.Sales.Analytics.BudgetPlanner.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_budget_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:invoice_hint, fetch_invoice_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:account_hint, fetch_account_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.budget_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
