defmodule Corpus.Catalog.Support.Reports.ReceiptReader.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsupportreports_receipt_reader" do
    field :receipt_key, :string
    field :priority, :integer, default: 13
    field :labels, {:array, :string}, default: []
    field :parcel_hint, :integer
    field :record_hint, :string
    field :claim_hint, :boolean
    field :charge_hint, :integer
    field :route_hint, :integer
    field :ticket_hint, :string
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
      where: row.receipt_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.receipt_key}
  end
end
