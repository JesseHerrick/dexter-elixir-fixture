defmodule Corpus.Orders.Events.Operations.Archive.RecordStore.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "ordersevents_record_store" do
    field :record_key, :string
    field :priority, :integer, default: 2
    field :labels, {:array, :string}, default: []
    field :shipment_hint, :integer
    field :budget_hint, :boolean
    field :entry_hint, :boolean
    field :route_hint, :string
    field :quote_hint, :integer
    field :receipt_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:record_key, :priority])
    |> validate_required([:record_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.record_key == ^key and row.priority >= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.record_key}
  end
end
