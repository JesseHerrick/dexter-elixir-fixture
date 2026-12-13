defmodule Corpus.Shipping.Finance.Regional.StockRegistry.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "shippingfinance_stock_registry" do
    field :stock_key, :string
    field :priority, :integer, default: 3
    field :labels, {:array, :string}, default: []
    field :entry_hint, :string
    field :budget_hint, :integer
    field :batch_hint, :string
    field :stock_hint, :string
    field :address_hint, :integer
    field :invoice_hint, :string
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
