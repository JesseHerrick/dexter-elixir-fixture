defmodule Corpus.Routing.Support.BatchResolver.Context do
  use Corpus.Routing.Support.BatchResolver.Tagged, tag: :pending
  alias Corpus.Routing.Support.BatchResolver.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_batch_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:claim_hint, fetch_claim_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:route_hint, fetch_route_hint(record)}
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
