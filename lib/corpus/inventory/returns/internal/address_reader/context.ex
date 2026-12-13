defmodule Corpus.Inventory.Returns.Internal.AddressReader.Context do
  use Corpus.Inventory.Returns.Internal.AddressReader.Tagged, tag: :pending
  alias Corpus.Inventory.Returns.Internal.AddressReader.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_address_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:account_hint, fetch_account_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)},
          {:route_hint, fetch_route_hint(record)}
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
