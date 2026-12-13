defmodule Corpus.Catalog.Inventory.Inventory.Shared.BatchFilter.Context do
  use Corpus.Catalog.Inventory.Inventory.Shared.BatchFilter.Tagged, tag: :draft
  alias Corpus.Catalog.Inventory.Inventory.Shared.BatchFilter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_batch_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:order_hint, fetch_order_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.batch_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
