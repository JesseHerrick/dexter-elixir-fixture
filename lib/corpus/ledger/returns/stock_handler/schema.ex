defmodule Corpus.Ledger.Returns.StockHandler.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "ledgerreturns_stock_handler" do
    field :stock_key, :string
    field :priority, :integer, default: 5
    field :labels, {:array, :string}, default: []
    field :order_hint, :integer
    field :batch_hint, :integer
    field :stock_hint, :string
    field :shipment_hint, :boolean
    field :record_hint, :boolean
    field :entry_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:stock_key, :priority])
    |> validate_required([:stock_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.stock_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.stock_key}
  end
end
