defmodule Corpus.Catalog.Dispatch.Routing.Archive.BudgetResolver.Context do
  use Corpus.Catalog.Dispatch.Routing.Archive.BudgetResolver.Tagged, tag: :draft
  alias Corpus.Catalog.Dispatch.Routing.Archive.BudgetResolver.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_budget_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:record_hint, fetch_record_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:order_hint, fetch_order_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.budget_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
