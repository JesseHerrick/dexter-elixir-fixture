defmodule Corpus.Catalog.Billing.Shipping.Regional.EntryValidator.Context do
  use Corpus.Catalog.Billing.Shipping.Regional.EntryValidator.Tagged, tag: :queued
  alias Corpus.Catalog.Billing.Shipping.Regional.EntryValidator.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_entry_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:route_hint, fetch_route_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:entry_hint, fetch_entry_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.entry_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
