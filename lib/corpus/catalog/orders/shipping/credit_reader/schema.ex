defmodule Corpus.Catalog.Orders.Shipping.CreditReader.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogordersshipping_credit_reader" do
    field :credit_key, :string
    field :priority, :integer, default: 12
    field :labels, {:array, :string}, default: []
    field :entry_hint, :string
    field :quote_hint, :boolean
    field :credit_hint, :integer
    field :charge_hint, :integer
    field :shipment_hint, :string
    field :budget_hint, :string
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
      where: row.credit_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.credit_key}
  end
end
