defmodule Corpus.Reports.Billing.Analytics.EntryBuilder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "reportsbilling_entry_builder" do
    field :entry_key, :string
    field :priority, :integer, default: 16
    field :labels, {:array, :string}, default: []
    field :budget_hint, :boolean
    field :stock_hint, :boolean
    field :credit_hint, :boolean
    field :batch_hint, :integer
    field :order_hint, :boolean
    field :charge_hint, :string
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
