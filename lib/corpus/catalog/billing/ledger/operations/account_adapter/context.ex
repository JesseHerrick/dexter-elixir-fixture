defmodule Corpus.Catalog.Billing.Ledger.Operations.AccountAdapter.Context do
  use Corpus.Catalog.Billing.Ledger.Operations.AccountAdapter.Tagged, tag: :draft
  alias Corpus.Catalog.Billing.Ledger.Operations.AccountAdapter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_account_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:cart_hint, fetch_cart_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:address_hint, fetch_address_hint(record)}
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
