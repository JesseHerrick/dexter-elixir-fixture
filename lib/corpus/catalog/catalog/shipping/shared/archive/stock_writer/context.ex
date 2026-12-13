defmodule Corpus.Catalog.Catalog.Shipping.Shared.Archive.StockWriter.Context do
  use Corpus.Catalog.Catalog.Shipping.Shared.Archive.StockWriter.Tagged, tag: :pending
  alias Corpus.Catalog.Catalog.Shipping.Shared.Archive.StockWriter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_stock_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:budget_hint, fetch_budget_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.stock_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
