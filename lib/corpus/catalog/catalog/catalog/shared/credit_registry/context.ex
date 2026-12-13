defmodule Corpus.Catalog.Catalog.Catalog.Shared.CreditRegistry.Context do
  use Corpus.Catalog.Catalog.Catalog.Shared.CreditRegistry.Tagged, tag: :pending
  alias Corpus.Catalog.Catalog.Catalog.Shared.CreditRegistry.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_credit_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:batch_hint, fetch_batch_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:address_hint, fetch_address_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.credit_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
