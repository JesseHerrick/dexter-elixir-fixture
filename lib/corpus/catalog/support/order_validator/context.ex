defmodule Corpus.Catalog.Support.OrderValidator.Context do
  use Corpus.Catalog.Support.OrderValidator.Tagged, tag: :draft
  alias Corpus.Catalog.Support.OrderValidator.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_order_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:budget_hint, fetch_budget_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.order_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
