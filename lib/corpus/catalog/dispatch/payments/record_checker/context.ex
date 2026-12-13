defmodule Corpus.Catalog.Dispatch.Payments.RecordChecker.Context do
  use Corpus.Catalog.Dispatch.Payments.RecordChecker.Tagged, tag: :draft
  alias Corpus.Catalog.Dispatch.Payments.RecordChecker.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_record_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:record_hint, fetch_record_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:item_hint, fetch_item_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.record_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
