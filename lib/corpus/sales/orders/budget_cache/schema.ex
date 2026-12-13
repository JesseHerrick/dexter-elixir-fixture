defmodule Corpus.Sales.Orders.BudgetCache.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "salesorders_budget_cache" do
    field :budget_key, :string
    field :priority, :integer, default: 6
    field :labels, {:array, :string}, default: []
    field :record_hint, :string
    field :cart_hint, :string
    field :credit_hint, :integer
    field :quote_hint, :boolean
    field :receipt_hint, :boolean
    field :shipment_hint, :integer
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
