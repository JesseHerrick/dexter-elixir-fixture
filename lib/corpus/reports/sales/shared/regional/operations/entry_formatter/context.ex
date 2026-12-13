defmodule Corpus.Reports.Sales.Shared.Regional.Operations.EntryFormatter.Context do
  use Corpus.Reports.Sales.Shared.Regional.Operations.EntryFormatter.Tagged, tag: :queued
  alias Corpus.Reports.Sales.Shared.Regional.Operations.EntryFormatter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_entry_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:item_hint, fetch_item_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:credit_hint, fetch_credit_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.entry_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
