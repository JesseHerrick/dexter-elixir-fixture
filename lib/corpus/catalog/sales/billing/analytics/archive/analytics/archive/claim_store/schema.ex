defmodule Corpus.Catalog.Sales.Billing.Analytics.Archive.Analytics.Archive.ClaimStore.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsalesbilling_claim_store" do
    field :claim_key, :string
    field :priority, :integer, default: 4
    field :labels, {:array, :string}, default: []
    field :shipment_hint, :integer
    field :address_hint, :string
    field :parcel_hint, :boolean
    field :route_hint, :integer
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
      where: row.claim_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.claim_key}
  end
end
