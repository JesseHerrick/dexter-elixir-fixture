defmodule Corpus.Payments.Shipping.Analytics.Shared.Operations.BudgetAdapter.Context do
  use Corpus.Payments.Shipping.Analytics.Shared.Operations.BudgetAdapter.Tagged, tag: :queued
  alias Corpus.Payments.Shipping.Analytics.Shared.Operations.BudgetAdapter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_budget_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:invoice_hint, fetch_invoice_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)}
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
