defmodule Corpus.Finance.Orders.BudgetEncoder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "financeorders_budget_encoder" do
    field :budget_key, :string
    field :priority, :integer, default: 16
    field :labels, {:array, :string}, default: []
    field :cart_hint, :integer
    field :address_hint, :integer
    field :invoice_hint, :integer
    field :order_hint, :boolean
    field :receipt_hint, :string
    field :stock_hint, :integer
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
