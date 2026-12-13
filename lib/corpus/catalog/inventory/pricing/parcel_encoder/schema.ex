defmodule Corpus.Catalog.Inventory.Pricing.ParcelEncoder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "cataloginventorypricing_parcel_encoder" do
    field :parcel_key, :string
    field :priority, :integer, default: 11
    field :labels, {:array, :string}, default: []
    field :stock_hint, :string
    field :route_hint, :integer
    field :entry_hint, :string
    field :item_hint, :boolean
    field :charge_hint, :string
    field :parcel_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:parcel_key, :priority])
    |> validate_required([:parcel_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.parcel_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.parcel_key}
  end
end
