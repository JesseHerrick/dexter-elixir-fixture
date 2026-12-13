defmodule Corpus.Catalog.Pricing.Events.Internal.Regional.ItemValidator.Context do
  use Corpus.Catalog.Pricing.Events.Internal.Regional.ItemValidator.Tagged, tag: :pending
  alias Corpus.Catalog.Pricing.Events.Internal.Regional.ItemValidator.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_item_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:cart_hint, fetch_cart_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.item_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
