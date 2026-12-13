defmodule Corpus.Catalog.Shipping.Shipping.Archive.ItemFilter.Context do
  use Corpus.Catalog.Shipping.Shipping.Archive.ItemFilter.Tagged, tag: :pending
  alias Corpus.Catalog.Shipping.Shipping.Archive.ItemFilter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_item_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:item_hint, fetch_item_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.item_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
