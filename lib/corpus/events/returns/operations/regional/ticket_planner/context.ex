defmodule Corpus.Events.Returns.Operations.Regional.TicketPlanner.Context do
  use Corpus.Events.Returns.Operations.Regional.TicketPlanner.Tagged, tag: :draft
  alias Corpus.Events.Returns.Operations.Regional.TicketPlanner.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_ticket_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:batch_hint, fetch_batch_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)}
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
