defmodule Corpus.Catalog.Orders.Routing.Analytics.AddressResolver.Context do
  use Corpus.Catalog.Orders.Routing.Analytics.AddressResolver.Tagged, tag: :pending
  alias Corpus.Catalog.Orders.Routing.Analytics.AddressResolver.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_address_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:entry_hint, fetch_entry_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.address_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
