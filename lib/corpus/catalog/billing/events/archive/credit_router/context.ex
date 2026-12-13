defmodule Corpus.Catalog.Billing.Events.Archive.CreditRouter.Context do
  use Corpus.Catalog.Billing.Events.Archive.CreditRouter.Tagged, tag: :pending
  alias Corpus.Catalog.Billing.Events.Archive.CreditRouter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_credit_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:record_hint, fetch_record_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.credit_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
