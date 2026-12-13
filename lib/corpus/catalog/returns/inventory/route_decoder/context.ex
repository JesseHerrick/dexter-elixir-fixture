defmodule Corpus.Catalog.Returns.Inventory.RouteDecoder.Context do
  use Corpus.Catalog.Returns.Inventory.RouteDecoder.Tagged, tag: :pending
  alias Corpus.Catalog.Returns.Inventory.RouteDecoder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_route_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:claim_hint, fetch_claim_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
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
