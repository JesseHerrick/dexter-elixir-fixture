defmodule Corpus.Catalog.Payments.Returns.ReceiptWriter.Context do
  use Corpus.Catalog.Payments.Returns.ReceiptWriter.Tagged, tag: :draft
  alias Corpus.Catalog.Payments.Returns.ReceiptWriter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_receipt_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:entry_hint, fetch_entry_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:route_hint, fetch_route_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.receipt_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
