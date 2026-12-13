defmodule Corpus.Catalog.Catalog.Billing.OrderAdapter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogcatalogbilling_order_adapter" do
    field :order_key, :string
    field :priority, :integer, default: 12
    field :labels, {:array, :string}, default: []
    field :ticket_hint, :boolean
    field :address_hint, :string
    field :item_hint, :boolean
    field :claim_hint, :integer
    field :invoice_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:order_key, :priority])
    |> validate_required([:order_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.order_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.order_key}
  end
end
