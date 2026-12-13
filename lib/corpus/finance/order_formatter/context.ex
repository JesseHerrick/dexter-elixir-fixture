defmodule Corpus.Finance.OrderFormatter.Context do
  use Corpus.Finance.OrderFormatter.Tagged, tag: :draft
  alias Corpus.Finance.OrderFormatter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_order_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:quote_hint, fetch_quote_hint(record)},
          {:address_hint, fetch_address_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.order_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
