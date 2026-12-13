defmodule Corpus.Billing.Shipping.RouteWriter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "billingshipping_route_writer" do
    field :route_key, :string
    field :priority, :integer, default: 5
    field :labels, {:array, :string}, default: []
    field :address_hint, :string
    field :shipment_hint, :integer
    field :cart_hint, :string
    field :parcel_hint, :integer
    field :invoice_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:route_key, :priority])
    |> validate_required([:route_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.route_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.route_key}
  end
end
