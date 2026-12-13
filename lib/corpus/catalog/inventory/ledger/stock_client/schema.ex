defmodule Corpus.Catalog.Inventory.Ledger.StockClient.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "cataloginventoryledger_stock_client" do
    field :stock_key, :string
    field :priority, :integer, default: 15
    field :labels, {:array, :string}, default: []
    field :shipment_hint, :string
    field :quote_hint, :string
    field :route_hint, :boolean
    field :batch_hint, :boolean
    field :item_hint, :boolean
    field :record_hint, :boolean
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
      order_by: [asc: row.priority],
      select: {row.id, row.stock_key}
  end
end
