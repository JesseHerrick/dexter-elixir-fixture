defmodule Corpus.Catalog.Pricing.Support.TicketFormatter.Context do
  use Corpus.Catalog.Pricing.Support.TicketFormatter.Tagged, tag: :pending
  alias Corpus.Catalog.Pricing.Support.TicketFormatter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_ticket_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:receipt_hint, fetch_receipt_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:item_hint, fetch_item_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.ticket_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
