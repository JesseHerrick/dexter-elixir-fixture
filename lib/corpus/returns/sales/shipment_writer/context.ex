defmodule Corpus.Returns.Sales.ShipmentWriter.Context do
  use Corpus.Returns.Sales.ShipmentWriter.Tagged, tag: :draft
  alias Corpus.Returns.Sales.ShipmentWriter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_shipment_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:shipment_hint, fetch_shipment_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.shipment_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
