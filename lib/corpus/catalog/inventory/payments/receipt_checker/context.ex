defmodule Corpus.Catalog.Inventory.Payments.ReceiptChecker.Context do
  use Corpus.Catalog.Inventory.Payments.ReceiptChecker.Tagged, tag: :draft
  alias Corpus.Catalog.Inventory.Payments.ReceiptChecker.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_receipt_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:invoice_hint, fetch_invoice_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:charge_hint, fetch_charge_hint(record)}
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
