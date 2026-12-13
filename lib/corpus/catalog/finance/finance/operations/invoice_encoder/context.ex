defmodule Corpus.Catalog.Finance.Finance.Operations.InvoiceEncoder.Context do
  use Corpus.Catalog.Finance.Finance.Operations.InvoiceEncoder.Tagged, tag: :queued
  alias Corpus.Catalog.Finance.Finance.Operations.InvoiceEncoder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_invoice_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:record_hint, fetch_record_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.invoice_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
