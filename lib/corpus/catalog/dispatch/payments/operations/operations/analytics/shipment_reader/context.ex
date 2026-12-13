defmodule Corpus.Catalog.Dispatch.Payments.Operations.Operations.Analytics.ShipmentReader.Context do
  use Corpus.Catalog.Dispatch.Payments.Operations.Operations.Analytics.ShipmentReader.Tagged,
    tag: :draft

  alias Corpus.Catalog.Dispatch.Payments.Operations.Operations.Analytics.ShipmentReader.{
    Resource,
    Schema
  }

  defdelegate lookup(key), to: Resource, as: :find_shipment_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:address_hint, fetch_address_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.shipment_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
