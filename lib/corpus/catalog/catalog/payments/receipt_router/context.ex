defmodule Corpus.Catalog.Catalog.Payments.ReceiptRouter.Context do
  use Corpus.Catalog.Catalog.Payments.ReceiptRouter.Tagged, tag: :queued
  alias Corpus.Catalog.Catalog.Payments.ReceiptRouter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_receipt_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:record_hint, fetch_record_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:item_hint, fetch_item_hint(record)}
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
