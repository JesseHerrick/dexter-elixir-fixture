defmodule Corpus.Pricing.Pricing.Operations.InvoiceFilter.Context do
  use Corpus.Pricing.Pricing.Operations.InvoiceFilter.Tagged, tag: :draft
  alias Corpus.Pricing.Pricing.Operations.InvoiceFilter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_invoice_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:order_hint, fetch_order_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:cart_hint, fetch_cart_hint(record)}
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
