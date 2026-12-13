defmodule Corpus.Catalog.Routing.Ledger.Archive.ChargeClient.Context do
  use Corpus.Catalog.Routing.Ledger.Archive.ChargeClient.Tagged, tag: :queued
  alias Corpus.Catalog.Routing.Ledger.Archive.ChargeClient.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_charge_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:cart_hint, fetch_cart_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)}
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
