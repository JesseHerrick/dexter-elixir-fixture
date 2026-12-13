defmodule Corpus.Catalog.Reports.Reports.ChargeFilter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogreportsreports_charge_filter" do
    field :charge_key, :string
    field :priority, :integer, default: 19
    field :labels, {:array, :string}, default: []
    field :item_hint, :integer
    field :cart_hint, :string
    field :receipt_hint, :integer
    field :ticket_hint, :boolean
    field :budget_hint, :string
    field :quote_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:charge_key, :priority])
    |> validate_required([:charge_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.charge_key == ^key and row.priority >= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.charge_key}
  end
end
