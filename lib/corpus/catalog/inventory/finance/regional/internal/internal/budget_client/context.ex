defmodule Corpus.Catalog.Inventory.Finance.Regional.Internal.Internal.BudgetClient.Context do
  use Corpus.Catalog.Inventory.Finance.Regional.Internal.Internal.BudgetClient.Tagged, tag: :draft

  alias Corpus.Catalog.Inventory.Finance.Regional.Internal.Internal.BudgetClient.{
    Resource,
    Schema
  }

  defdelegate lookup(key), to: Resource, as: :find_budget_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:parcel_hint, fetch_parcel_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:claim_hint, fetch_claim_hint(record)}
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
