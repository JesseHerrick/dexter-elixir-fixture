defmodule Corpus.Billing.Routing.Internal.BudgetChecker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "billingrouting_budget_checker" do
    field :budget_key, :string
    field :priority, :integer, default: 1
    field :labels, {:array, :string}, default: []
    field :invoice_hint, :string
    field :parcel_hint, :string
    field :quote_hint, :string
    field :charge_hint, :string
    field :batch_hint, :string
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
