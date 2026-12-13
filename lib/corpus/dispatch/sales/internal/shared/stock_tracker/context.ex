defmodule Corpus.Dispatch.Sales.Internal.Shared.StockTracker.Context do
  use Corpus.Dispatch.Sales.Internal.Shared.StockTracker.Tagged, tag: :queued
  alias Corpus.Dispatch.Sales.Internal.Shared.StockTracker.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_stock_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:claim_hint, fetch_claim_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:entry_hint, fetch_entry_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.stock_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
