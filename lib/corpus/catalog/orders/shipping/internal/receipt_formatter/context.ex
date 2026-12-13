defmodule Corpus.Catalog.Orders.Shipping.Internal.ReceiptFormatter.Context do
  use Corpus.Catalog.Orders.Shipping.Internal.ReceiptFormatter.Tagged, tag: :queued
  alias Corpus.Catalog.Orders.Shipping.Internal.ReceiptFormatter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_receipt_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:batch_hint, fetch_batch_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:address_hint, fetch_address_hint(record)}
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
