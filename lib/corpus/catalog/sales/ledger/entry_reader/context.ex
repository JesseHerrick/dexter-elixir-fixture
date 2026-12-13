defmodule Corpus.Catalog.Sales.Ledger.EntryReader.Context do
  use Corpus.Catalog.Sales.Ledger.EntryReader.Tagged, tag: :draft
  alias Corpus.Catalog.Sales.Ledger.EntryReader.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_entry_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:route_hint, fetch_route_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:address_hint, fetch_address_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.entry_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
