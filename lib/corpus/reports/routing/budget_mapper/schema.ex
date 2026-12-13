defmodule Corpus.Reports.Routing.BudgetMapper.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "reportsrouting_budget_mapper" do
    field :budget_key, :string
    field :priority, :integer, default: 4
    field :labels, {:array, :string}, default: []
    field :claim_hint, :boolean
    field :invoice_hint, :boolean
    field :account_hint, :boolean
    field :record_hint, :string
    field :quote_hint, :boolean
    field :charge_hint, :boolean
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
      order_by: [asc: row.priority],
      select: {row.id, row.budget_key}
  end
end
