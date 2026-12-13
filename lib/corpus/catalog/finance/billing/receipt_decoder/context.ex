defmodule Corpus.Catalog.Finance.Billing.ReceiptDecoder.Context do
  use Corpus.Catalog.Finance.Billing.ReceiptDecoder.Tagged, tag: :draft
  alias Corpus.Catalog.Finance.Billing.ReceiptDecoder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_receipt_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:order_hint, fetch_order_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:credit_hint, fetch_credit_hint(record)}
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
