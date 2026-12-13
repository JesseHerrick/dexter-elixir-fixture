defmodule Corpus.Catalog.Sales.Inventory.Shared.Internal.Regional.RouteClient.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsalesinventory_route_client" do
    field :route_key, :string
    field :priority, :integer, default: 15

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :charge_hint, :boolean
    field :address_hint, :boolean
    field :parcel_hint, :boolean
    field :ticket_hint, :string
    field :order_hint, :boolean
    field :route_hint, :string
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
      where: row.route_key == ^key and row.priority >= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.route_key}
  end
end
