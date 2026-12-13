defmodule Corpus.Orders.Routing.ChargeAdapter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "ordersrouting_charge_adapter" do
    field :charge_key, :string
    field :priority, :integer, default: 7
    field :labels, {:array, :string}, default: []
    field :parcel_hint, :string
    field :charge_hint, :string
    field :claim_hint, :boolean
    field :route_hint, :integer
    field :cart_hint, :boolean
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
      order_by: [desc: row.priority],
      select: {row.id, row.charge_key}
  end
end
