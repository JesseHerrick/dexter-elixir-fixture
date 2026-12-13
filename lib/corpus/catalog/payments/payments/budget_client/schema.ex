defmodule Corpus.Catalog.Payments.Payments.BudgetClient.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogpaymentspayments_budget_client" do
    field :budget_key, :string
    field :priority, :integer, default: 1
    field :labels, {:array, :string}, default: []
    field :quote_hint, :boolean
    field :parcel_hint, :boolean
    field :item_hint, :boolean
    field :stock_hint, :string
    field :order_hint, :integer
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
      where: row.budget_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.budget_key}
  end
end
