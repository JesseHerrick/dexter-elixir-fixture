defmodule Corpus.Catalog.Pricing.Catalog.Shared.BudgetClient.Context do
  use Corpus.Catalog.Pricing.Catalog.Shared.BudgetClient.Tagged, tag: :pending
  alias Corpus.Catalog.Pricing.Catalog.Shared.BudgetClient.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_budget_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:record_hint, fetch_record_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)}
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
