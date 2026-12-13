defmodule Corpus.Catalog.Sales.Pricing.Shared.Analytics.ClaimTracker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsalespricing_claim_tracker" do
    field :claim_key, :string
    field :priority, :integer, default: 9
    field :labels, {:array, :string}, default: []
    field :receipt_hint, :integer
    field :cart_hint, :integer
    field :charge_hint, :string
    field :shipment_hint, :boolean
    field :route_hint, :integer
    field :item_hint, :boolean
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
