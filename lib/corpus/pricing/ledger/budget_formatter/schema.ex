defmodule Corpus.Pricing.Ledger.BudgetFormatter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "pricingledger_budget_formatter" do
    field :budget_key, :string
    field :priority, :integer, default: 10
    field :labels, {:array, :string}, default: []
    field :entry_hint, :boolean
    field :receipt_hint, :integer
    field :batch_hint, :integer
    field :invoice_hint, :integer
    field :quote_hint, :integer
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
