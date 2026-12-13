defmodule Corpus.Catalog.Orders.Reports.Shared.ParcelCache.Context do
  use Corpus.Catalog.Orders.Reports.Shared.ParcelCache.Tagged, tag: :pending
  alias Corpus.Catalog.Orders.Reports.Shared.ParcelCache.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_parcel_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:account_hint, fetch_account_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:stock_hint, fetch_stock_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.parcel_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
