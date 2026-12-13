defmodule Corpus.Catalog.Finance.Returns.Analytics.Operations.ClaimMapper.Context do
  use Corpus.Catalog.Finance.Returns.Analytics.Operations.ClaimMapper.Tagged, tag: :queued
  alias Corpus.Catalog.Finance.Returns.Analytics.Operations.ClaimMapper.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_claim_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:parcel_hint, fetch_parcel_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:record_hint, fetch_record_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.claim_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
