defmodule Corpus.Catalog.Inventory.Inventory.Regional.BudgetPlanner.Context do
  use Corpus.Catalog.Inventory.Inventory.Regional.BudgetPlanner.Tagged, tag: :draft
  alias Corpus.Catalog.Inventory.Inventory.Regional.BudgetPlanner.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_budget_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:budget_hint, fetch_budget_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:item_hint, fetch_item_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.budget_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
