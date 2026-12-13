defmodule Corpus.Catalog.Payments.Catalog.Analytics.ItemFilter.Context do
  use Corpus.Catalog.Payments.Catalog.Analytics.ItemFilter.Tagged, tag: :draft
  alias Corpus.Catalog.Payments.Catalog.Analytics.ItemFilter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_item_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:budget_hint, fetch_budget_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:account_hint, fetch_account_hint(record)}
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
