defmodule Corpus.Orders.Catalog.Operations.ItemRegistry.Context do
  use Corpus.Orders.Catalog.Operations.ItemRegistry.Tagged, tag: :pending
  alias Corpus.Orders.Catalog.Operations.ItemRegistry.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_item_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:order_hint, fetch_order_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.item_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
