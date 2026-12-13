defmodule Corpus.Orders.Reports.Analytics.Internal.Internal.Internal.BudgetDecoder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "ordersreports_budget_decoder" do
    field :budget_key, :string
    field :priority, :integer, default: 8
    field :labels, {:array, :string}, default: []
    field :stock_hint, :string
    field :parcel_hint, :boolean
    field :ticket_hint, :integer
    field :claim_hint, :integer
    field :account_hint, :boolean
    field :budget_hint, :boolean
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
