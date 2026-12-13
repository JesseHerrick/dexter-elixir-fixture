defmodule Corpus.Catalog.Pricing.Returns.AddressEncoder.Context do
  use Corpus.Catalog.Pricing.Returns.AddressEncoder.Tagged, tag: :queued
  alias Corpus.Catalog.Pricing.Returns.AddressEncoder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_address_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:entry_hint, fetch_entry_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:address_hint, fetch_address_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:record_hint, fetch_record_hint(record)}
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
