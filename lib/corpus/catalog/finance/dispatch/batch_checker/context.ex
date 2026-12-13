defmodule Corpus.Catalog.Finance.Dispatch.BatchChecker.Context do
  use Corpus.Catalog.Finance.Dispatch.BatchChecker.Tagged, tag: :draft
  alias Corpus.Catalog.Finance.Dispatch.BatchChecker.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_batch_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:quote_hint, fetch_quote_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:address_hint, fetch_address_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.batch_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
