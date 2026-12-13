defmodule Corpus.Catalog.Payments.Payments.TicketFormatter.Context do
  use Corpus.Catalog.Payments.Payments.TicketFormatter.Tagged, tag: :pending
  alias Corpus.Catalog.Payments.Payments.TicketFormatter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_ticket_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:item_hint, fetch_item_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:batch_hint, fetch_batch_hint(record)}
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
