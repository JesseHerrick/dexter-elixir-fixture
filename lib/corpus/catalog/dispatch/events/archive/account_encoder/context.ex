defmodule Corpus.Catalog.Dispatch.Events.Archive.AccountEncoder.Context do
  use Corpus.Catalog.Dispatch.Events.Archive.AccountEncoder.Tagged, tag: :pending
  alias Corpus.Catalog.Dispatch.Events.Archive.AccountEncoder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_account_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:account_hint, fetch_account_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:claim_hint, fetch_claim_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.account_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
