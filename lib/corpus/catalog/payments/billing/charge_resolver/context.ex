defmodule Corpus.Catalog.Payments.Billing.ChargeResolver.Context do
  use Corpus.Catalog.Payments.Billing.ChargeResolver.Tagged, tag: :queued
  alias Corpus.Catalog.Payments.Billing.ChargeResolver.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_charge_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:batch_hint, fetch_batch_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.charge_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
