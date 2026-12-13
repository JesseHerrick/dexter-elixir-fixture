defmodule Corpus.Reports.Sales.Shared.Regional.Operations.EntryFormatter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "reportssales_entry_formatter" do
    field :entry_key, :string
    field :priority, :integer, default: 14
    field :labels, {:array, :string}, default: []
    field :item_hint, :integer
    field :record_hint, :integer
    field :stock_hint, :integer
    field :ticket_hint, :string
    field :address_hint, :boolean
    field :credit_hint, :boolean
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
      where: row.entry_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.entry_key}
  end
end
