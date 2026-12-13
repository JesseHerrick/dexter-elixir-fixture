defmodule Corpus.Orders.Reports.Analytics.Internal.Internal.Internal.BudgetDecoder.Context do
  use Corpus.Orders.Reports.Analytics.Internal.Internal.Internal.BudgetDecoder.Tagged, tag: :draft

  alias Corpus.Orders.Reports.Analytics.Internal.Internal.Internal.BudgetDecoder.{
    Resource,
    Schema
  }

  defdelegate lookup(key), to: Resource, as: :find_budget_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:stock_hint, fetch_stock_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:budget_hint, fetch_budget_hint(record)}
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
