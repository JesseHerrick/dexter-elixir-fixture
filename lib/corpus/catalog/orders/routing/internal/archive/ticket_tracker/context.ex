defmodule Corpus.Catalog.Orders.Routing.Internal.Archive.TicketTracker.Context do
  use Corpus.Catalog.Orders.Routing.Internal.Archive.TicketTracker.Tagged, tag: :queued
  alias Corpus.Catalog.Orders.Routing.Internal.Archive.TicketTracker.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_ticket_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:cart_hint, fetch_cart_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:charge_hint, fetch_charge_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.ticket_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
