defmodule Corpus.Catalog.Shipping.Inventory.InvoiceBuilder.Context do
  use Corpus.Catalog.Shipping.Inventory.InvoiceBuilder.Tagged, tag: :draft
  alias Corpus.Catalog.Shipping.Inventory.InvoiceBuilder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_invoice_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:batch_hint, fetch_batch_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:route_hint, fetch_route_hint(record)}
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
