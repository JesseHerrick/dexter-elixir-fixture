defmodule Corpus.Ledger.Catalog.ClaimReader.Context do
  use Corpus.Ledger.Catalog.ClaimReader.Tagged, tag: :queued
  alias Corpus.Ledger.Catalog.ClaimReader.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_claim_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:ticket_hint, fetch_ticket_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:entry_hint, fetch_entry_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.claim_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
