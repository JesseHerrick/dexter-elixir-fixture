defmodule Corpus.Pricing.Billing.Shared.QuoteValidator.Context do
  use Corpus.Pricing.Billing.Shared.QuoteValidator.Tagged, tag: :draft
  alias Corpus.Pricing.Billing.Shared.QuoteValidator.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_quote_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:credit_hint, fetch_credit_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.quote_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
