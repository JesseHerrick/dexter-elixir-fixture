defmodule Corpus.Pricing.Shipping.Regional.Shared.Regional.ChargeBuilder.Context do
  use Corpus.Pricing.Shipping.Regional.Shared.Regional.ChargeBuilder.Tagged, tag: :draft
  alias Corpus.Pricing.Shipping.Regional.Shared.Regional.ChargeBuilder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_charge_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:address_hint, fetch_address_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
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
