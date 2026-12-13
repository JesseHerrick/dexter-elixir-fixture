defmodule Corpus.Dispatch.Routing.ReceiptRouter.Context do
  use Corpus.Dispatch.Routing.ReceiptRouter.Tagged, tag: :pending
  alias Corpus.Dispatch.Routing.ReceiptRouter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_receipt_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:address_hint, fetch_address_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:entry_hint, fetch_entry_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.receipt_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
