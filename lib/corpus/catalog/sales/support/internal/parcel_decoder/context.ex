defmodule Corpus.Catalog.Sales.Support.Internal.ParcelDecoder.Context do
  use Corpus.Catalog.Sales.Support.Internal.ParcelDecoder.Tagged, tag: :draft
  alias Corpus.Catalog.Sales.Support.Internal.ParcelDecoder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_parcel_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:batch_hint, fetch_batch_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:budget_hint, fetch_budget_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.parcel_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
