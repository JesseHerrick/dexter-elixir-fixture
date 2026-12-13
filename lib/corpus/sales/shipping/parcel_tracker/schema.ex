defmodule Corpus.Sales.Shipping.ParcelTracker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "salesshipping_parcel_tracker" do
    field :parcel_key, :string
    field :priority, :integer, default: 18
    field :labels, {:array, :string}, default: []
    field :stock_hint, :boolean
    field :order_hint, :string
    field :item_hint, :string
    field :quote_hint, :integer
    field :ticket_hint, :string
    field :batch_hint, :integer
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
      where: row.parcel_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.parcel_key}
  end
end
