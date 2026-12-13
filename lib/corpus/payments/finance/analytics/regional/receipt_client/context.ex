defmodule Corpus.Payments.Finance.Analytics.Regional.ReceiptClient.Context do
  use Corpus.Payments.Finance.Analytics.Regional.ReceiptClient.Tagged, tag: :queued
  alias Corpus.Payments.Finance.Analytics.Regional.ReceiptClient.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_receipt_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:record_hint, fetch_record_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:item_hint, fetch_item_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.receipt_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
