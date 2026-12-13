defmodule Corpus.Billing.Shipping.ReceiptFilter.Context do
  use Corpus.Billing.Shipping.ReceiptFilter.Tagged, tag: :draft
  alias Corpus.Billing.Shipping.ReceiptFilter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_receipt_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:shipment_hint, fetch_shipment_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.receipt_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
