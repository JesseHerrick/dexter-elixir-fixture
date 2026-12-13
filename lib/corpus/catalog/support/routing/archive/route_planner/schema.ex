defmodule Corpus.Catalog.Support.Routing.Archive.RoutePlanner.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsupportrouting_route_planner" do
    field :route_key, :string
    field :priority, :integer, default: 12
    field :labels, {:array, :string}, default: []
    field :budget_hint, :integer
    field :batch_hint, :boolean
    field :cart_hint, :integer
    field :claim_hint, :boolean
    field :order_hint, :string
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
      where: row.route_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.route_key}
  end
end
