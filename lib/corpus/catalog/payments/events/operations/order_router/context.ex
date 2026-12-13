defmodule Corpus.Catalog.Payments.Events.Operations.OrderRouter.Context do
  use Corpus.Catalog.Payments.Events.Operations.OrderRouter.Tagged, tag: :queued
  alias Corpus.Catalog.Payments.Events.Operations.OrderRouter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_order_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:receipt_hint, fetch_receipt_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:order_hint, fetch_order_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.order_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
