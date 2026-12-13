defmodule Corpus.Catalog.Sales.Dispatch.Regional.Shared.RouteCache.Context do
  use Corpus.Catalog.Sales.Dispatch.Regional.Shared.RouteCache.Tagged, tag: :draft
  alias Corpus.Catalog.Sales.Dispatch.Regional.Shared.RouteCache.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_route_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:parcel_hint, fetch_parcel_hint(record)},
          {:ticket_hint, fetch_ticket_hint(record)},
          {:stock_hint, fetch_stock_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)}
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
