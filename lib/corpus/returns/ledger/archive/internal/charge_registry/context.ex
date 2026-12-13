defmodule Corpus.Returns.Ledger.Archive.Internal.ChargeRegistry.Context do
  use Corpus.Returns.Ledger.Archive.Internal.ChargeRegistry.Tagged, tag: :queued
  alias Corpus.Returns.Ledger.Archive.Internal.ChargeRegistry.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_charge_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:address_hint, fetch_address_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:record_hint, fetch_record_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.charge_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
