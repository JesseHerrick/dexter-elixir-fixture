defmodule Corpus.Events.Returns.Operations.Analytics.ChargeTracker.Context do
  use Corpus.Events.Returns.Operations.Analytics.ChargeTracker.Tagged, tag: :queued
  alias Corpus.Events.Returns.Operations.Analytics.ChargeTracker.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_charge_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:stock_hint, fetch_stock_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:credit_hint, fetch_credit_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.charge_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
