defmodule Corpus.Catalog.Payments.Support.Shared.RecordFormatter.Context do
  use Corpus.Catalog.Payments.Support.Shared.RecordFormatter.Tagged, tag: :queued
  alias Corpus.Catalog.Payments.Support.Shared.RecordFormatter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_record_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:charge_hint, fetch_charge_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.record_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
