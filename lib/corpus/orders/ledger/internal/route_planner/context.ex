defmodule Corpus.Orders.Ledger.Internal.RoutePlanner.Context do
  use Corpus.Orders.Ledger.Internal.RoutePlanner.Tagged, tag: :pending
  alias Corpus.Orders.Ledger.Internal.RoutePlanner.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_route_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:cart_hint, fetch_cart_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:batch_hint, fetch_batch_hint(record)}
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
