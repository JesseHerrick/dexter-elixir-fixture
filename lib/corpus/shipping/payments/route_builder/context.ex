defmodule Corpus.Shipping.Payments.RouteBuilder.Context do
  use Corpus.Shipping.Payments.RouteBuilder.Tagged, tag: :draft
  alias Corpus.Shipping.Payments.RouteBuilder.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_route_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:record_hint, fetch_record_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.route_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
