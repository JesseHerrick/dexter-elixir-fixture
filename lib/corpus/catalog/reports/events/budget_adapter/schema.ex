defmodule Corpus.Catalog.Reports.Events.BudgetAdapter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogreportsevents_budget_adapter" do
    field :budget_key, :string
    field :priority, :integer, default: 9
    field :labels, {:array, :string}, default: []
    field :budget_hint, :string
    field :stock_hint, :boolean
    field :batch_hint, :string
    field :item_hint, :integer
    field :route_hint, :string
    field :cart_hint, :boolean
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
      where: row.budget_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.budget_key}
  end
end
