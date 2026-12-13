defmodule Corpus.Catalog.Support.Reports.ReceiptReader.Context do
  use Corpus.Catalog.Support.Reports.ReceiptReader.Tagged, tag: :draft
  alias Corpus.Catalog.Support.Reports.ReceiptReader.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_receipt_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:parcel_hint, fetch_parcel_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)}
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
