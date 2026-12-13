defmodule Corpus.Events.Shipping.TicketWriter.Context do
  use Corpus.Events.Shipping.TicketWriter.Tagged, tag: :pending
  alias Corpus.Events.Shipping.TicketWriter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_ticket_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:charge_hint, fetch_charge_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)}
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
