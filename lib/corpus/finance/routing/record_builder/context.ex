defmodule Corpus.Finance.Routing.RecordBuilder.Context do
  use Corpus.Finance.Routing.RecordBuilder.Tagged, tag: :draft
  alias Corpus.Finance.Routing.RecordBuilder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_record_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:item_hint, fetch_item_hint(record)},
          {:order_hint, fetch_order_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.record_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
