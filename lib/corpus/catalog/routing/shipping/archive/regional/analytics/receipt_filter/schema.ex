defmodule Corpus.Catalog.Routing.Shipping.Archive.Regional.Analytics.ReceiptFilter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogroutingshipping_receipt_filter" do
    field :receipt_key, :string
    field :priority, :integer, default: 15
    field :labels, {:array, :string}, default: []
    field :record_hint, :integer
    field :charge_hint, :integer
    field :batch_hint, :string
    field :entry_hint, :string
    field :item_hint, :string
    field :route_hint, :integer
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
      where: row.receipt_key == ^key and row.priority >= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.receipt_key}
  end
end
