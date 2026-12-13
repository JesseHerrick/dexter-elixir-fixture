defmodule Corpus.Dispatch.Pricing.ShipmentClient.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "dispatchpricing_shipment_client" do
    field :shipment_key, :string
    field :priority, :integer, default: 12
    field :labels, {:array, :string}, default: []
    field :record_hint, :string
    field :entry_hint, :string
    field :route_hint, :integer
    field :charge_hint, :integer
    field :stock_hint, :integer
    field :budget_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:shipment_key, :priority])
    |> validate_required([:shipment_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.shipment_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.shipment_key}
  end
end
