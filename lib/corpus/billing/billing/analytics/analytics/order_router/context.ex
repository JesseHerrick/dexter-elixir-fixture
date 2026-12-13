defmodule Corpus.Billing.Billing.Analytics.Analytics.OrderRouter.Context do
  use Corpus.Billing.Billing.Analytics.Analytics.OrderRouter.Tagged, tag: :pending
  alias Corpus.Billing.Billing.Analytics.Analytics.OrderRouter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_order_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:claim_hint, fetch_claim_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.order_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
