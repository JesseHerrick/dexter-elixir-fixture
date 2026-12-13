defmodule Corpus.Catalog.Finance.Routing.Internal.Regional.CreditRegistry.Context do
  use Corpus.Catalog.Finance.Routing.Internal.Regional.CreditRegistry.Tagged, tag: :queued
  alias Corpus.Catalog.Finance.Routing.Internal.Regional.CreditRegistry.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_credit_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:route_hint, fetch_route_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)}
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
