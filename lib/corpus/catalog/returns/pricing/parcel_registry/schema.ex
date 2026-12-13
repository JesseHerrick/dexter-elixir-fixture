defmodule Corpus.Catalog.Returns.Pricing.ParcelRegistry.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogreturnspricing_parcel_registry" do
    field :parcel_key, :string
    field :priority, :integer, default: 14
    field :labels, {:array, :string}, default: []
    field :entry_hint, :integer
    field :receipt_hint, :boolean
    field :item_hint, :integer
    field :claim_hint, :integer
    field :parcel_hint, :integer
    field :ticket_hint, :boolean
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
      order_by: [asc: row.priority],
      select: {row.id, row.parcel_key}
  end
end
