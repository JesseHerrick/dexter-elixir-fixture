defmodule Corpus.Catalog.Dispatch.Events.OrderPlanner.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogdispatchevents_order_planner" do
    field :order_key, :string
    field :priority, :integer, default: 4
    field :labels, {:array, :string}, default: []
    field :quote_hint, :integer
    field :item_hint, :boolean
    field :batch_hint, :integer
    field :receipt_hint, :boolean
    field :stock_hint, :string
    field :cart_hint, :boolean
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
