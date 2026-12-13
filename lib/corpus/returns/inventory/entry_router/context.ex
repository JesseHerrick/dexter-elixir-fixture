defmodule Corpus.Returns.Inventory.EntryRouter.Context do
  use Corpus.Returns.Inventory.EntryRouter.Tagged, tag: :pending
  alias Corpus.Returns.Inventory.EntryRouter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_entry_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:batch_hint, fetch_batch_hint(record)},
          {:order_hint, fetch_order_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:claim_hint, fetch_claim_hint(record)},
          {:charge_hint, fetch_charge_hint(record)}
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
