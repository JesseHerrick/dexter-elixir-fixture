defmodule Corpus.Billing.Returns.Archive.BudgetChecker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "billingreturns_budget_checker" do
    field :budget_key, :string
    field :priority, :integer, default: 9
    field :labels, {:array, :string}, default: []
    field :invoice_hint, :integer
    field :ticket_hint, :string
    field :budget_hint, :boolean
    field :route_hint, :integer
    field :quote_hint, :boolean
    field :credit_hint, :integer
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
      where: row.budget_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.budget_key}
  end
end
