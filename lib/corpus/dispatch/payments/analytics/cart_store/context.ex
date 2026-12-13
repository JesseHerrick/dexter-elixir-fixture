defmodule Corpus.Dispatch.Payments.Analytics.CartStore.Context do
  use Corpus.Dispatch.Payments.Analytics.CartStore.Tagged, tag: :queued
  alias Corpus.Dispatch.Payments.Analytics.CartStore.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_cart_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:credit_hint, fetch_credit_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:cart_hint, fetch_cart_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.cart_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
