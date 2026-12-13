defmodule Corpus.Catalog.Reports.Ledger.Archive.Operations.Regional.CartClient.Context do
  use Corpus.Catalog.Reports.Ledger.Archive.Operations.Regional.CartClient.Tagged, tag: :draft
  alias Corpus.Catalog.Reports.Ledger.Archive.Operations.Regional.CartClient.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_cart_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:claim_hint, fetch_claim_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)}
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
