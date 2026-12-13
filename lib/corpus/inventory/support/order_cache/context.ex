defmodule Corpus.Inventory.Support.OrderCache.Context do
  use Corpus.Inventory.Support.OrderCache.Tagged, tag: :queued
  alias Corpus.Inventory.Support.OrderCache.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_order_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:charge_hint, fetch_charge_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.order_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
