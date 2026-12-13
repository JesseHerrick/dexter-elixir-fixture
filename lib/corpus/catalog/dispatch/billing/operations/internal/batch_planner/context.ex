defmodule Corpus.Catalog.Dispatch.Billing.Operations.Internal.BatchPlanner.Context do
  use Corpus.Catalog.Dispatch.Billing.Operations.Internal.BatchPlanner.Tagged, tag: :pending
  alias Corpus.Catalog.Dispatch.Billing.Operations.Internal.BatchPlanner.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_batch_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:order_hint, fetch_order_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.batch_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
