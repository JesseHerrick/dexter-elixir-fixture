defmodule Corpus.Shipping.Inventory.Internal.RoutePlanner.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "shippinginventory_route_planner" do
    field :route_key, :string
    field :priority, :integer, default: 17

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :batch_hint, :integer
    field :account_hint, :boolean
    field :parcel_hint, :string
    field :order_hint, :string
    field :stock_hint, :integer
    field :cart_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:route_key, :priority])
    |> validate_required([:route_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.route_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.route_key}
  end
end
