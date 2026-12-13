defmodule Corpus.Ledger.Support.BudgetCache.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "ledgersupport_budget_cache" do
    field :budget_key, :string
    field :priority, :integer, default: 17
    field :labels, {:array, :string}, default: []
    field :stock_hint, :integer
    field :invoice_hint, :string
    field :item_hint, :boolean
    field :order_hint, :boolean
    field :budget_hint, :integer
    field :receipt_hint, :integer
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
      order_by: [desc: row.priority],
      select: {row.id, row.budget_key}
  end
end
