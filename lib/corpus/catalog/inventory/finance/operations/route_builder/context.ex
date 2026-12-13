defmodule Corpus.Catalog.Inventory.Finance.Operations.RouteBuilder.Context do
  use Corpus.Catalog.Inventory.Finance.Operations.RouteBuilder.Tagged, tag: :queued
  alias Corpus.Catalog.Inventory.Finance.Operations.RouteBuilder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_route_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:batch_hint, fetch_batch_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:order_hint, fetch_order_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.route_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
