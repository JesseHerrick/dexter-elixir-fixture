defmodule Corpus.Pricing.Shipping.Internal.RouteWriter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "pricingshipping_route_writer" do
    field :route_key, :string
    field :priority, :integer, default: 5
    field :labels, {:array, :string}, default: []
    field :route_hint, :string
    field :batch_hint, :string
    field :record_hint, :integer
    field :cart_hint, :string
    field :stock_hint, :string
    field :invoice_hint, :string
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
      where: row.route_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.route_key}
  end
end
