defmodule Corpus.Catalog.Shipping.Events.Analytics.OrderDecoder.Context do
  use Corpus.Catalog.Shipping.Events.Analytics.OrderDecoder.Tagged, tag: :draft
  alias Corpus.Catalog.Shipping.Events.Analytics.OrderDecoder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_order_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:invoice_hint, fetch_invoice_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.order_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
