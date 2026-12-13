defmodule Corpus.Inventory.Pricing.BudgetFormatter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "inventorypricing_budget_formatter" do
    field :budget_key, :string
    field :priority, :integer, default: 4
    field :labels, {:array, :string}, default: []
    field :charge_hint, :boolean
    field :batch_hint, :string
    field :quote_hint, :integer
    field :order_hint, :integer
    field :address_hint, :string
    field :stock_hint, :boolean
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
