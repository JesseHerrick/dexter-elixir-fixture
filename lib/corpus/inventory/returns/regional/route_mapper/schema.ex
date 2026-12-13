defmodule Corpus.Inventory.Returns.Regional.RouteMapper.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "inventoryreturns_route_mapper" do
    field :route_key, :string
    field :priority, :integer, default: 8

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :ticket_hint, :string
    field :charge_hint, :string
    field :parcel_hint, :boolean
    field :record_hint, :string
    field :credit_hint, :boolean
    field :quote_hint, :boolean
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
