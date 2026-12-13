defmodule Corpus.Catalog.Returns.Payments.Analytics.InvoiceChecker.Context do
  use Corpus.Catalog.Returns.Payments.Analytics.InvoiceChecker.Tagged, tag: :draft
  alias Corpus.Catalog.Returns.Payments.Analytics.InvoiceChecker.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_invoice_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:parcel_hint, fetch_parcel_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.invoice_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
