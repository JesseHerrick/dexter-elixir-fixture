defmodule Corpus.Catalog.Catalog.Reports.Regional.Archive.Internal.EntryCache.Context do
  use Corpus.Catalog.Catalog.Reports.Regional.Archive.Internal.EntryCache.Tagged, tag: :pending
  alias Corpus.Catalog.Catalog.Reports.Regional.Archive.Internal.EntryCache.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_entry_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:item_hint, fetch_item_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.entry_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
