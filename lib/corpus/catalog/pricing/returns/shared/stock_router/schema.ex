defmodule Corpus.Catalog.Pricing.Returns.Shared.StockRouter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogpricingreturns_stock_router" do
    field :stock_key, :string
    field :priority, :integer, default: 1
    field :labels, {:array, :string}, default: []
    field :shipment_hint, :boolean
    field :parcel_hint, :string
    field :budget_hint, :integer
    field :quote_hint, :boolean
    field :route_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:stock_key, :priority])
    |> validate_required([:stock_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.stock_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.stock_key}
  end
end
