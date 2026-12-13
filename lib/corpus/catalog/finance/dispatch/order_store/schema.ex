defmodule Corpus.Catalog.Finance.Dispatch.OrderStore.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogfinancedispatch_order_store" do
    field :order_key, :string
    field :priority, :integer, default: 6
    field :labels, {:array, :string}, default: []
    field :batch_hint, :boolean
    field :stock_hint, :boolean
    field :order_hint, :string
    field :quote_hint, :string
    field :budget_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:order_key, :priority])
    |> validate_required([:order_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.order_key == ^key and row.priority >= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.order_key}
  end
end
