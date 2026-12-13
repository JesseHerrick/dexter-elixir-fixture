defmodule Corpus.Catalog.Shipping.Orders.ChargeStore.Context do
  use Corpus.Catalog.Shipping.Orders.ChargeStore.Tagged, tag: :draft
  alias Corpus.Catalog.Shipping.Orders.ChargeStore.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_charge_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:claim_hint, fetch_claim_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.charge_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
