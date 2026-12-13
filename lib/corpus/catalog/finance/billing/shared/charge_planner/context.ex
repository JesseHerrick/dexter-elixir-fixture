defmodule Corpus.Catalog.Finance.Billing.Shared.ChargePlanner.Context do
  use Corpus.Catalog.Finance.Billing.Shared.ChargePlanner.Tagged, tag: :queued
  alias Corpus.Catalog.Finance.Billing.Shared.ChargePlanner.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_charge_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:item_hint, fetch_item_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:stock_hint, fetch_stock_hint(record)}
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
