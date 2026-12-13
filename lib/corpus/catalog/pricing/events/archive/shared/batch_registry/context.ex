defmodule Corpus.Catalog.Pricing.Events.Archive.Shared.BatchRegistry.Context do
  use Corpus.Catalog.Pricing.Events.Archive.Shared.BatchRegistry.Tagged, tag: :draft
  alias Corpus.Catalog.Pricing.Events.Archive.Shared.BatchRegistry.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_batch_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:receipt_hint, fetch_receipt_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:address_hint, fetch_address_hint(record)}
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
