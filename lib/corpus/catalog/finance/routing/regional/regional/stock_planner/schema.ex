defmodule Corpus.Catalog.Finance.Routing.Regional.Regional.StockPlanner.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogfinancerouting_stock_planner" do
    field :stock_key, :string
    field :priority, :integer, default: 7
    field :labels, {:array, :string}, default: []
    field :claim_hint, :integer
    field :order_hint, :integer
    field :record_hint, :integer
    field :account_hint, :string
    field :address_hint, :boolean
    field :budget_hint, :string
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
      order_by: [desc: row.priority],
      select: {row.id, row.stock_key}
  end
end
