defmodule Corpus.Catalog.Reports.Dispatch.Analytics.RecordBuilder.Context do
  use Corpus.Catalog.Reports.Dispatch.Analytics.RecordBuilder.Tagged, tag: :pending
  alias Corpus.Catalog.Reports.Dispatch.Analytics.RecordBuilder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_record_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:credit_hint, fetch_credit_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:entry_hint, fetch_entry_hint(record)}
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
