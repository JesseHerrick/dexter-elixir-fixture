defmodule Corpus.Catalog.Orders.Support.OrderResolver.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogorderssupport_order_resolver" do
    field :order_key, :string
    field :priority, :integer, default: 7
    field :labels, {:array, :string}, default: []
    field :address_hint, :integer
    field :claim_hint, :boolean
    field :invoice_hint, :string
    field :quote_hint, :string
    field :credit_hint, :boolean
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
