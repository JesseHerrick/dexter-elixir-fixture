defmodule Corpus.Catalog.Sales.Payments.Shared.StockChecker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsalespayments_stock_checker" do
    field :stock_key, :string
    field :priority, :integer, default: 9
    field :labels, {:array, :string}, default: []
    field :order_hint, :integer
    field :entry_hint, :boolean
    field :item_hint, :boolean
    field :record_hint, :string
    field :batch_hint, :boolean
    field :claim_hint, :integer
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
      where: row.stock_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.stock_key}
  end
end
