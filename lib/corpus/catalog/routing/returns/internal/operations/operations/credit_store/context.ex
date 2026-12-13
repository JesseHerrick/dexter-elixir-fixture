defmodule Corpus.Catalog.Routing.Returns.Internal.Operations.Operations.CreditStore.Context do
  use Corpus.Catalog.Routing.Returns.Internal.Operations.Operations.CreditStore.Tagged,
    tag: :pending

  alias Corpus.Catalog.Routing.Returns.Internal.Operations.Operations.CreditStore.{
    Resource,
    Schema
  }

  defdelegate lookup(key), to: Resource, as: :find_credit_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:cart_hint, fetch_cart_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:quote_hint, fetch_quote_hint(record)}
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
