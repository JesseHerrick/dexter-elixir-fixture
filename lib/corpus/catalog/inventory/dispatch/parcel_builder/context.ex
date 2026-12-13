defmodule Corpus.Catalog.Inventory.Dispatch.ParcelBuilder.Context do
  use Corpus.Catalog.Inventory.Dispatch.ParcelBuilder.Tagged, tag: :pending
  alias Corpus.Catalog.Inventory.Dispatch.ParcelBuilder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_parcel_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:batch_hint, fetch_batch_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:item_hint, fetch_item_hint(record)}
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
