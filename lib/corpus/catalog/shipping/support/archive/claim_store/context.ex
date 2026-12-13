defmodule Corpus.Catalog.Shipping.Support.Archive.ClaimStore.Context do
  use Corpus.Catalog.Shipping.Support.Archive.ClaimStore.Tagged, tag: :pending
  alias Corpus.Catalog.Shipping.Support.Archive.ClaimStore.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_claim_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:charge_hint, fetch_charge_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)}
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
