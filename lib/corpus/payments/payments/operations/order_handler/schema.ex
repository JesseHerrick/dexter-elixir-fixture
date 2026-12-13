defmodule Corpus.Payments.Payments.Operations.OrderHandler.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "paymentspayments_order_handler" do
    field :order_key, :string
    field :priority, :integer, default: 3
    field :labels, {:array, :string}, default: []
    field :charge_hint, :string
    field :parcel_hint, :boolean
    field :record_hint, :boolean
    field :order_hint, :integer
    field :ticket_hint, :integer
    field :cart_hint, :string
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
