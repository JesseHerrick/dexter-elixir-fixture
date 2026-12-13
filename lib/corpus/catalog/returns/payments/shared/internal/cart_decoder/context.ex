defmodule Corpus.Catalog.Returns.Payments.Shared.Internal.CartDecoder.Context do
  use Corpus.Catalog.Returns.Payments.Shared.Internal.CartDecoder.Tagged, tag: :pending
  alias Corpus.Catalog.Returns.Payments.Shared.Internal.CartDecoder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_cart_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:claim_hint, fetch_claim_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)}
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
