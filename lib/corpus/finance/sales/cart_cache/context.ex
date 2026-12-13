defmodule Corpus.Finance.Sales.CartCache.Context do
  use Corpus.Finance.Sales.CartCache.Tagged, tag: :pending
  alias Corpus.Finance.Sales.CartCache.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_cart_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:credit_hint, fetch_credit_hint(record)},
          {:route_hint, fetch_route_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:batch_hint, fetch_batch_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.cart_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
