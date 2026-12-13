defmodule Corpus.Catalog.Payments.Sales.Regional.AccountResolver.Context do
  use Corpus.Catalog.Payments.Sales.Regional.AccountResolver.Tagged, tag: :pending
  alias Corpus.Catalog.Payments.Sales.Regional.AccountResolver.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_account_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:charge_hint, fetch_charge_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)}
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
