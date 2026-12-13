defmodule Corpus.Catalog.Inventory.Reports.Shared.BatchBuilder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "cataloginventoryreports_batch_builder" do
    field :batch_key, :string
    field :priority, :integer, default: 7
    field :labels, {:array, :string}, default: []
    field :order_hint, :boolean
    field :item_hint, :boolean
    field :shipment_hint, :boolean
    field :invoice_hint, :string
    field :entry_hint, :boolean
    field :ticket_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:batch_key, :priority])
    |> validate_required([:batch_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.batch_key == ^key and row.priority >= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.batch_key}
  end
end
