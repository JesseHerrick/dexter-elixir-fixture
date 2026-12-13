defmodule Corpus.Orders.Shipping.ShipmentHandler.Context do
  use Corpus.Orders.Shipping.ShipmentHandler.Tagged, tag: :draft
  alias Corpus.Orders.Shipping.ShipmentHandler.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_shipment_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:account_hint, fetch_account_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.shipment_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
