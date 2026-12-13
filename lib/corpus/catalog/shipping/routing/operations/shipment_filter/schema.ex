defmodule Corpus.Catalog.Shipping.Routing.Operations.ShipmentFilter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogshippingrouting_shipment_filter" do
    field :shipment_key, :string
    field :priority, :integer, default: 18
    field :labels, {:array, :string}, default: []
    field :quote_hint, :integer
    field :item_hint, :string
    field :parcel_hint, :string
    field :cart_hint, :boolean
    field :charge_hint, :string
    field :account_hint, :integer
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
      where: row.shipment_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.shipment_key}
  end
end
