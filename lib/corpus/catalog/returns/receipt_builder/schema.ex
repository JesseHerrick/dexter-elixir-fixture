defmodule Corpus.Catalog.Returns.ReceiptBuilder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogreturns_receipt_builder" do
    field :receipt_key, :string
    field :priority, :integer, default: 16
    field :labels, {:array, :string}, default: []
    field :order_hint, :integer
    field :entry_hint, :string
    field :cart_hint, :string
    field :stock_hint, :integer
    field :record_hint, :string
    field :account_hint, :integer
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
      order_by: [desc: row.priority],
      select: {row.id, row.receipt_key}
  end
end
