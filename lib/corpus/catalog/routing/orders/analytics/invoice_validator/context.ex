defmodule Corpus.Catalog.Routing.Orders.Analytics.InvoiceValidator.Context do
  use Corpus.Catalog.Routing.Orders.Analytics.InvoiceValidator.Tagged, tag: :draft
  alias Corpus.Catalog.Routing.Orders.Analytics.InvoiceValidator.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_invoice_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:batch_hint, fetch_batch_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:entry_hint, fetch_entry_hint(record)}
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
