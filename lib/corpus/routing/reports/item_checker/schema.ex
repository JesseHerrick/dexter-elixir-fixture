defmodule Corpus.Routing.Reports.ItemChecker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "routingreports_item_checker" do
    field :item_key, :string
    field :priority, :integer, default: 0
    field :labels, {:array, :string}, default: []
    field :entry_hint, :string
    field :quote_hint, :integer
    field :stock_hint, :boolean
    field :parcel_hint, :integer
    field :account_hint, :boolean
    field :receipt_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:item_key, :priority])
    |> validate_required([:item_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.item_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.item_key}
  end
end
