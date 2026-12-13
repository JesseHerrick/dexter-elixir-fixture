defmodule Corpus.Catalog.Dispatch.Reports.Shared.AddressCache.Context do
  use Corpus.Catalog.Dispatch.Reports.Shared.AddressCache.Tagged, tag: :draft
  alias Corpus.Catalog.Dispatch.Reports.Shared.AddressCache.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_address_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:account_hint, fetch_account_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.address_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
