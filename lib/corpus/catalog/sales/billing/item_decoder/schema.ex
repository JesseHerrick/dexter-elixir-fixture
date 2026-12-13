defmodule Corpus.Catalog.Sales.Billing.ItemDecoder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsalesbilling_item_decoder" do
    field :item_key, :string
    field :priority, :integer, default: 14
    field :labels, {:array, :string}, default: []
    field :quote_hint, :boolean
    field :record_hint, :string
    field :budget_hint, :boolean
    field :charge_hint, :integer
    field :invoice_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:item_key, :priority])
    |> validate_required([:item_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.item_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.item_key}
  end
end
