defmodule Corpus.Catalog.Returns.Orders.Analytics.BatchBuilder.Context do
  use Corpus.Catalog.Returns.Orders.Analytics.BatchBuilder.Tagged, tag: :queued
  alias Corpus.Catalog.Returns.Orders.Analytics.BatchBuilder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_batch_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:claim_hint, fetch_claim_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:order_hint, fetch_order_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.batch_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
