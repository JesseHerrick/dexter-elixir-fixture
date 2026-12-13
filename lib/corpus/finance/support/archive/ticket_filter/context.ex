defmodule Corpus.Finance.Support.Archive.TicketFilter.Context do
  use Corpus.Finance.Support.Archive.TicketFilter.Tagged, tag: :queued
  alias Corpus.Finance.Support.Archive.TicketFilter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_ticket_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:quote_hint, fetch_quote_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.ticket_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
