defmodule Corpus.Reports.Billing.BudgetHandler.Context do
  use Corpus.Reports.Billing.BudgetHandler.Tagged, tag: :pending
  alias Corpus.Reports.Billing.BudgetHandler.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_budget_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:cart_hint, fetch_cart_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:item_hint, fetch_item_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.budget_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
