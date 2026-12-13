defmodule Corpus.Ledger.Catalog.RecordTracker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "ledgercatalog_record_tracker" do
    field :record_key, :string
    field :priority, :integer, default: 18
    field :labels, {:array, :string}, default: []
    field :receipt_hint, :string
    field :parcel_hint, :integer
    field :budget_hint, :boolean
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
      where: row.record_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.record_key}
  end
end
