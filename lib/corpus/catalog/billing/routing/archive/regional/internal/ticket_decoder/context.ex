defmodule Corpus.Catalog.Billing.Routing.Archive.Regional.Internal.TicketDecoder.Context do
  use Corpus.Catalog.Billing.Routing.Archive.Regional.Internal.TicketDecoder.Tagged, tag: :draft
  alias Corpus.Catalog.Billing.Routing.Archive.Regional.Internal.TicketDecoder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_ticket_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:address_hint, fetch_address_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.ticket_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
