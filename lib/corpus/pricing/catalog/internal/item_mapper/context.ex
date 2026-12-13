defmodule Corpus.Pricing.Catalog.Internal.ItemMapper.Context do
  use Corpus.Pricing.Catalog.Internal.ItemMapper.Tagged, tag: :draft
  alias Corpus.Pricing.Catalog.Internal.ItemMapper.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_item_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:stock_hint, fetch_stock_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:item_hint, fetch_item_hint(record)}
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
