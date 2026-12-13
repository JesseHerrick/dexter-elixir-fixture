defmodule Corpus.Catalog.Shipping.Support.Regional.CreditResolver.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogshippingsupport_credit_resolver" do
    field :credit_key, :string
    field :priority, :integer, default: 0
    field :labels, {:array, :string}, default: []
    field :cart_hint, :boolean
    field :item_hint, :boolean
    field :record_hint, :string
    field :order_hint, :integer
    field :credit_hint, :string
    field :charge_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:credit_key, :priority])
    |> validate_required([:credit_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.credit_key == ^key and row.priority >= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.credit_key}
  end
end
