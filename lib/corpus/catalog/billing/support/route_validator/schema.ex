defmodule Corpus.Catalog.Billing.Support.RouteValidator.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogbillingsupport_route_validator" do
    field :route_key, :string
    field :priority, :integer, default: 4
    field :labels, {:array, :string}, default: []
    field :order_hint, :boolean
    field :batch_hint, :boolean
    field :account_hint, :integer
    field :ticket_hint, :string
    field :record_hint, :integer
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
