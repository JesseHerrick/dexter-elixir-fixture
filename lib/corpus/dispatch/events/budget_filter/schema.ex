defmodule Corpus.Dispatch.Events.BudgetFilter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "dispatchevents_budget_filter" do
    field :budget_key, :string
    field :priority, :integer, default: 13
    field :labels, {:array, :string}, default: []
    field :parcel_hint, :string
    field :order_hint, :string
    field :address_hint, :string
    field :cart_hint, :string
    field :record_hint, :integer
    field :batch_hint, :integer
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
