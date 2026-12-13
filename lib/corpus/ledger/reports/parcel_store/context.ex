defmodule Corpus.Ledger.Reports.ParcelStore.Context do
  use Corpus.Ledger.Reports.ParcelStore.Tagged, tag: :queued
  alias Corpus.Ledger.Reports.ParcelStore.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_parcel_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:ticket_hint, fetch_ticket_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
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
