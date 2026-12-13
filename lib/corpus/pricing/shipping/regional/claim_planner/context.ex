defmodule Corpus.Pricing.Shipping.Regional.ClaimPlanner.Context do
  use Corpus.Pricing.Shipping.Regional.ClaimPlanner.Tagged, tag: :draft
  alias Corpus.Pricing.Shipping.Regional.ClaimPlanner.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_claim_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:order_hint, fetch_order_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:record_hint, fetch_record_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.claim_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
