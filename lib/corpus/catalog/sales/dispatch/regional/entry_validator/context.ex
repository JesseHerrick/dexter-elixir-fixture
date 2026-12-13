defmodule Corpus.Catalog.Sales.Dispatch.Regional.EntryValidator.Context do
  use Corpus.Catalog.Sales.Dispatch.Regional.EntryValidator.Tagged, tag: :queued
  alias Corpus.Catalog.Sales.Dispatch.Regional.EntryValidator.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_entry_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:claim_hint, fetch_claim_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:budget_hint, fetch_budget_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.entry_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
