defmodule Corpus.Catalog.Catalog.Routing.Shared.RouteValidator.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogcatalogrouting_route_validator" do
    field :route_key, :string
    field :priority, :integer, default: 5
    field :labels, {:array, :string}, default: []
    field :address_hint, :string
    field :stock_hint, :integer
    field :record_hint, :string
    field :account_hint, :boolean
    field :claim_hint, :integer
    field :entry_hint, :integer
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
