defmodule Corpus.Catalog.Routing.Inventory.ShipmentValidator.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogroutinginventory_shipment_validator" do
    field :shipment_key, :string
    field :priority, :integer, default: 0
    field :labels, {:array, :string}, default: []
    field :credit_hint, :integer
    field :charge_hint, :boolean
    field :receipt_hint, :string
    field :account_hint, :integer
    field :route_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:shipment_key, :priority])
    |> validate_required([:shipment_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.shipment_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.shipment_key}
  end
end
