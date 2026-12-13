defmodule Corpus.Catalog.Dispatch.Billing.Regional.RecordChecker.Context do
  use Corpus.Catalog.Dispatch.Billing.Regional.RecordChecker.Tagged, tag: :draft
  alias Corpus.Catalog.Dispatch.Billing.Regional.RecordChecker.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_record_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:parcel_hint, fetch_parcel_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:item_hint, fetch_item_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.record_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
