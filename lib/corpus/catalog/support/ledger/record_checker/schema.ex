defmodule Corpus.Catalog.Support.Ledger.RecordChecker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsupportledger_record_checker" do
    field :record_key, :string
    field :priority, :integer, default: 9
    field :labels, {:array, :string}, default: []
    field :stock_hint, :integer
    field :credit_hint, :string
    field :receipt_hint, :integer
    field :entry_hint, :integer
    field :shipment_hint, :string
    field :quote_hint, :boolean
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
      order_by: [desc: row.priority],
      select: {row.id, row.record_key}
  end
end
