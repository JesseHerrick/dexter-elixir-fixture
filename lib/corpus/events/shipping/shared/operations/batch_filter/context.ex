defmodule Corpus.Events.Shipping.Shared.Operations.BatchFilter.Context do
  use Corpus.Events.Shipping.Shared.Operations.BatchFilter.Tagged, tag: :pending
  alias Corpus.Events.Shipping.Shared.Operations.BatchFilter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_batch_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:batch_hint, fetch_batch_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:item_hint, fetch_item_hint(record)},
          {:budget_hint, fetch_budget_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.batch_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
