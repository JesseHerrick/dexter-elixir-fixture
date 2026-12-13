defmodule Corpus.Catalog.Dispatch.Dispatch.Analytics.Analytics.BatchResolver.Context do
  use Corpus.Catalog.Dispatch.Dispatch.Analytics.Analytics.BatchResolver.Tagged, tag: :pending
  alias Corpus.Catalog.Dispatch.Dispatch.Analytics.Analytics.BatchResolver.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_batch_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:account_hint, fetch_account_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)}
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
