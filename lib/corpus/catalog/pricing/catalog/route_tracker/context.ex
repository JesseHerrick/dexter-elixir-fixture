defmodule Corpus.Catalog.Pricing.Catalog.RouteTracker.Context do
  use Corpus.Catalog.Pricing.Catalog.RouteTracker.Tagged, tag: :queued
  alias Corpus.Catalog.Pricing.Catalog.RouteTracker.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_route_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:charge_hint, fetch_charge_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.route_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
