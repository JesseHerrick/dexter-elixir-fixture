defmodule Corpus.Routing.Billing.Shared.AccountPlanner.Context do
  use Corpus.Routing.Billing.Shared.AccountPlanner.Tagged, tag: :draft
  alias Corpus.Routing.Billing.Shared.AccountPlanner.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_account_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:entry_hint, fetch_entry_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:account_hint, fetch_account_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.account_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
