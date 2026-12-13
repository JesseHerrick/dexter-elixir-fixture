defmodule Corpus.Returns.Orders.RecordStore.Context do
  use Corpus.Returns.Orders.RecordStore.Tagged, tag: :pending
  alias Corpus.Returns.Orders.RecordStore.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_record_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:order_hint, fetch_order_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:item_hint, fetch_item_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.record_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
