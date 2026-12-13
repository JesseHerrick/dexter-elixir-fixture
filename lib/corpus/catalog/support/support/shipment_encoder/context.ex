defmodule Corpus.Catalog.Support.Support.ShipmentEncoder.Context do
  use Corpus.Catalog.Support.Support.ShipmentEncoder.Tagged, tag: :pending
  alias Corpus.Catalog.Support.Support.ShipmentEncoder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_shipment_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:credit_hint, fetch_credit_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.shipment_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
