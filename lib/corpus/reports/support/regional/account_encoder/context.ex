defmodule Corpus.Reports.Support.Regional.AccountEncoder.Context do
  use Corpus.Reports.Support.Regional.AccountEncoder.Tagged, tag: :queued
  alias Corpus.Reports.Support.Regional.AccountEncoder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_account_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:claim_hint, fetch_claim_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:order_hint, fetch_order_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.account_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
