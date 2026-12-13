defmodule Corpus.Catalog.Returns.Billing.Shared.Archive.ChargeResolver.Context do
  use Corpus.Catalog.Returns.Billing.Shared.Archive.ChargeResolver.Tagged, tag: :draft
  alias Corpus.Catalog.Returns.Billing.Shared.Archive.ChargeResolver.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_charge_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:credit_hint, fetch_credit_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:order_hint, fetch_order_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.charge_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
