defmodule Corpus.Catalog.Inventory.Inventory.Regional.BudgetPlanner.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "cataloginventoryinventory_budget_planner" do
    field :budget_key, :string
    field :priority, :integer, default: 2
    field :labels, {:array, :string}, default: []
    field :budget_hint, :boolean
    field :invoice_hint, :integer
    field :account_hint, :integer
    field :stock_hint, :integer
    field :item_hint, :boolean
    field :charge_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:budget_key, :priority])
    |> validate_required([:budget_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.budget_key == ^key and row.priority >= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.budget_key}
  end
end
