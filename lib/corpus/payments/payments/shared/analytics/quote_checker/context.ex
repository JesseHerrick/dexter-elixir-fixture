defmodule Corpus.Payments.Payments.Shared.Analytics.QuoteChecker.Context do
  use Corpus.Payments.Payments.Shared.Analytics.QuoteChecker.Tagged, tag: :queued
  alias Corpus.Payments.Payments.Shared.Analytics.QuoteChecker.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_quote_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:batch_hint, fetch_batch_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:route_hint, fetch_route_hint(record)}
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
