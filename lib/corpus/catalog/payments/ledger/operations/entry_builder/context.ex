defmodule Corpus.Catalog.Payments.Ledger.Operations.EntryBuilder.Context do
  use Corpus.Catalog.Payments.Ledger.Operations.EntryBuilder.Tagged, tag: :pending
  alias Corpus.Catalog.Payments.Ledger.Operations.EntryBuilder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_entry_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:route_hint, fetch_route_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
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
