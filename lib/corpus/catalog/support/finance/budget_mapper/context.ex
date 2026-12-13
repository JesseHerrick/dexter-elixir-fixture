defmodule Corpus.Catalog.Support.Finance.BudgetMapper.Context do
  use Corpus.Catalog.Support.Finance.BudgetMapper.Tagged, tag: :queued
  alias Corpus.Catalog.Support.Finance.BudgetMapper.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_budget_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:account_hint, fetch_account_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:order_hint, fetch_order_hint(record)}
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
