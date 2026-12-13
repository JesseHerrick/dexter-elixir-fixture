defmodule Corpus.Catalog.Support.Orders.EntryMapper.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsupportorders_entry_mapper" do
    field :entry_key, :string
    field :priority, :integer, default: 13
    field :labels, {:array, :string}, default: []
    field :entry_hint, :integer
    field :cart_hint, :boolean
    field :record_hint, :boolean
    field :batch_hint, :integer
    field :receipt_hint, :string
    field :shipment_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:entry_key, :priority])
    |> validate_required([:entry_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.entry_key == ^key and row.priority >= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.entry_key}
  end
end
