defmodule Corpus.Routing.Inventory.Shared.Archive.Analytics.ClaimStore.Context do
  use Corpus.Routing.Inventory.Shared.Archive.Analytics.ClaimStore.Tagged, tag: :pending
  alias Corpus.Routing.Inventory.Shared.Archive.Analytics.ClaimStore.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_claim_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:claim_hint, fetch_claim_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.claim_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
