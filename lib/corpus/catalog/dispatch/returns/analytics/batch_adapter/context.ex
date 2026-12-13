defmodule Corpus.Catalog.Dispatch.Returns.Analytics.BatchAdapter.Context do
  use Corpus.Catalog.Dispatch.Returns.Analytics.BatchAdapter.Tagged, tag: :draft
  alias Corpus.Catalog.Dispatch.Returns.Analytics.BatchAdapter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_batch_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:account_hint, fetch_account_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:order_hint, fetch_order_hint(record)}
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
