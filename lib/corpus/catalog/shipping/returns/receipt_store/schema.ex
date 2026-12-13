defmodule Corpus.Catalog.Shipping.Returns.ReceiptStore.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogshippingreturns_receipt_store" do
    field :receipt_key, :string
    field :priority, :integer, default: 5
    field :labels, {:array, :string}, default: []
    field :budget_hint, :string
    field :batch_hint, :string
    field :invoice_hint, :boolean
    field :record_hint, :integer
    field :shipment_hint, :integer
    field :stock_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:receipt_key, :priority])
    |> validate_required([:receipt_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.receipt_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.receipt_key}
  end
end
