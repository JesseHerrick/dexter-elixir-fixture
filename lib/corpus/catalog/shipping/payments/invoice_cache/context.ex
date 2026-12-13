defmodule Corpus.Catalog.Shipping.Payments.InvoiceCache.Context do
  use Corpus.Catalog.Shipping.Payments.InvoiceCache.Tagged, tag: :queued
  alias Corpus.Catalog.Shipping.Payments.InvoiceCache.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_invoice_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:shipment_hint, fetch_shipment_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.invoice_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
