defmodule Corpus.Catalog.Billing.Payments.BudgetChecker.Context do
  use Corpus.Catalog.Billing.Payments.BudgetChecker.Tagged, tag: :pending
  alias Corpus.Catalog.Billing.Payments.BudgetChecker.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_budget_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:stock_hint, fetch_stock_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:credit_hint, fetch_credit_hint(record)}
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
