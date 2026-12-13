defmodule Corpus.Catalog.Inventory.Events.Internal.Operations.InvoiceRegistry.Context do
  use Corpus.Catalog.Inventory.Events.Internal.Operations.InvoiceRegistry.Tagged, tag: :queued
  alias Corpus.Catalog.Inventory.Events.Internal.Operations.InvoiceRegistry.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_invoice_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:ticket_hint, fetch_ticket_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:batch_hint, fetch_batch_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.invoice_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
