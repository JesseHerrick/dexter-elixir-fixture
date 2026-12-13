defmodule Corpus.Catalog.Catalog.Sales.Shared.RoutePlanner.Context do
  use Corpus.Catalog.Catalog.Sales.Shared.RoutePlanner.Tagged, tag: :queued
  alias Corpus.Catalog.Catalog.Sales.Shared.RoutePlanner.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_route_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:receipt_hint, fetch_receipt_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:account_hint, fetch_account_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.route_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
