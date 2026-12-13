defmodule Corpus.Catalog.Dispatch.Events.Analytics.QuoteResolver.Context do
  use Corpus.Catalog.Dispatch.Events.Analytics.QuoteResolver.Tagged, tag: :queued
  alias Corpus.Catalog.Dispatch.Events.Analytics.QuoteResolver.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_quote_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:address_hint, fetch_address_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:account_hint, fetch_account_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.quote_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
