defmodule Corpus.Ledger.Inventory.RouteRegistry.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "ledgerinventory_route_registry" do
    field :route_key, :string
    field :priority, :integer, default: 4
    field :labels, {:array, :string}, default: []
    field :ticket_hint, :integer
    field :batch_hint, :string
    field :quote_hint, :string
    field :claim_hint, :boolean
    field :shipment_hint, :integer
    field :receipt_hint, :integer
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
