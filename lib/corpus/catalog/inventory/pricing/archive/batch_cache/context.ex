defmodule Corpus.Catalog.Inventory.Pricing.Archive.BatchCache.Context do
  use Corpus.Catalog.Inventory.Pricing.Archive.BatchCache.Tagged, tag: :draft
  alias Corpus.Catalog.Inventory.Pricing.Archive.BatchCache.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_batch_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:stock_hint, fetch_stock_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.batch_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
