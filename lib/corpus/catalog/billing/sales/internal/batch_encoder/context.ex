defmodule Corpus.Catalog.Billing.Sales.Internal.BatchEncoder.Context do
  use Corpus.Catalog.Billing.Sales.Internal.BatchEncoder.Tagged, tag: :queued
  alias Corpus.Catalog.Billing.Sales.Internal.BatchEncoder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_batch_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:ticket_hint, fetch_ticket_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:quote_hint, fetch_quote_hint(record)}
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
