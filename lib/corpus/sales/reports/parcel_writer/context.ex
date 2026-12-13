defmodule Corpus.Sales.Reports.ParcelWriter.Context do
  use Corpus.Sales.Reports.ParcelWriter.Tagged, tag: :draft
  alias Corpus.Sales.Reports.ParcelWriter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_parcel_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:batch_hint, fetch_batch_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)},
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
             {:ok, result} <- Resource.create_record(record.parcel_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
