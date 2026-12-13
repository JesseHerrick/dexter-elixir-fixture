defmodule Corpus.Catalog.Finance.Orders.BudgetBuilder.Context do
  use Corpus.Catalog.Finance.Orders.BudgetBuilder.Tagged, tag: :draft
  alias Corpus.Catalog.Finance.Orders.BudgetBuilder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_budget_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:invoice_hint, fetch_invoice_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:cart_hint, fetch_cart_hint(record)}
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
