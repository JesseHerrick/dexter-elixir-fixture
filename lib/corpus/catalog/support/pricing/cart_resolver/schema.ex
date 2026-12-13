defmodule Corpus.Catalog.Support.Pricing.CartResolver.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsupportpricing_cart_resolver" do
    field :cart_key, :string
    field :priority, :integer, default: 4
    field :labels, {:array, :string}, default: []
    field :item_hint, :boolean
    field :shipment_hint, :string
    field :invoice_hint, :boolean
    field :account_hint, :boolean
    field :ticket_hint, :integer
    field :record_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:cart_key, :priority])
    |> validate_required([:cart_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.cart_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.cart_key}
  end
end
