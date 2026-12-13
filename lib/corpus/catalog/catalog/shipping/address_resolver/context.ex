defmodule Corpus.Catalog.Catalog.Shipping.AddressResolver.Context do
  use Corpus.Catalog.Catalog.Shipping.AddressResolver.Tagged, tag: :pending
  alias Corpus.Catalog.Catalog.Shipping.AddressResolver.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_address_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:order_hint, fetch_order_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:claim_hint, fetch_claim_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.address_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
