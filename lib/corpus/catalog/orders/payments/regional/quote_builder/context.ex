defmodule Corpus.Catalog.Orders.Payments.Regional.QuoteBuilder.Context do
  use Corpus.Catalog.Orders.Payments.Regional.QuoteBuilder.Tagged, tag: :queued
  alias Corpus.Catalog.Orders.Payments.Regional.QuoteBuilder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_quote_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:shipment_hint, fetch_shipment_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:record_hint, fetch_record_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.quote_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
