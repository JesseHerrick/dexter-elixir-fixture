defmodule Corpus.Catalog.Ledger.Inventory.TicketTracker.Context do
  use Corpus.Catalog.Ledger.Inventory.TicketTracker.Tagged, tag: :draft
  alias Corpus.Catalog.Ledger.Inventory.TicketTracker.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_ticket_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:charge_hint, fetch_charge_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.ticket_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
