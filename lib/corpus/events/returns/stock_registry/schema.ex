defmodule Corpus.Events.Returns.StockRegistry.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "eventsreturns_stock_registry" do
    field :stock_key, :string
    field :priority, :integer, default: 5
    field :labels, {:array, :string}, default: []
    field :budget_hint, :string
    field :receipt_hint, :string
    field :stock_hint, :string
    field :invoice_hint, :string
    field :account_hint, :boolean
    field :batch_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:stock_key, :priority])
    |> validate_required([:stock_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.stock_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.stock_key}
  end
end
