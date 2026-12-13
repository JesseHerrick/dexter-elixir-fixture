defmodule Corpus.Payments.Orders.Shared.Operations.InvoiceBuilder.Context do
  use Corpus.Payments.Orders.Shared.Operations.InvoiceBuilder.Tagged, tag: :draft
  alias Corpus.Payments.Orders.Shared.Operations.InvoiceBuilder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_invoice_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:charge_hint, fetch_charge_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:stock_hint, fetch_stock_hint(record)}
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
