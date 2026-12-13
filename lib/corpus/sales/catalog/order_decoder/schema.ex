defmodule Corpus.Sales.Catalog.OrderDecoder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "salescatalog_order_decoder" do
    field :order_key, :string
    field :priority, :integer, default: 18
    field :labels, {:array, :string}, default: []
    field :order_hint, :integer
    field :address_hint, :boolean
    field :budget_hint, :integer
    field :shipment_hint, :string
    field :charge_hint, :integer
    field :batch_hint, :integer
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
      order_by: [asc: row.priority],
      select: {row.id, row.order_key}
  end
end
