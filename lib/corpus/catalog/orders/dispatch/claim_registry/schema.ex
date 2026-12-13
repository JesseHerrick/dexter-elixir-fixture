defmodule Corpus.Catalog.Orders.Dispatch.ClaimRegistry.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogordersdispatch_claim_registry" do
    field :claim_key, :string
    field :priority, :integer, default: 3
    field :labels, {:array, :string}, default: []
    field :receipt_hint, :string
    field :route_hint, :integer
    field :account_hint, :boolean
    field :charge_hint, :integer
    field :claim_hint, :string
    field :shipment_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:claim_key, :priority])
    |> validate_required([:claim_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.claim_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.claim_key}
  end
end
