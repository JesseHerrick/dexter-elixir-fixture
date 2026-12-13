defmodule Corpus.Catalog.Payments.Events.Operations.OrderRouter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogpaymentsevents_order_router" do
    field :order_key, :string
    field :priority, :integer, default: 1
    field :labels, {:array, :string}, default: []
    field :receipt_hint, :integer
    field :route_hint, :string
    field :parcel_hint, :integer
    field :order_hint, :boolean
    field :charge_hint, :integer
    field :invoice_hint, :integer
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
      where: row.order_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.order_key}
  end
end
