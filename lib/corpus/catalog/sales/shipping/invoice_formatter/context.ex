defmodule Corpus.Catalog.Sales.Shipping.InvoiceFormatter.Context do
  use Corpus.Catalog.Sales.Shipping.InvoiceFormatter.Tagged, tag: :queued
  alias Corpus.Catalog.Sales.Shipping.InvoiceFormatter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_invoice_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:shipment_hint, fetch_shipment_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:budget_hint, fetch_budget_hint(record)}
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
