defmodule Corpus.Ledger.Reports.OrderWriter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "ledgerreports_order_writer" do
    field :order_key, :string
    field :priority, :integer, default: 8
    field :labels, {:array, :string}, default: []
    field :claim_hint, :boolean
    field :charge_hint, :string
    field :credit_hint, :boolean
    field :ticket_hint, :boolean
    field :quote_hint, :integer
    field :invoice_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:order_key, :priority])
    |> validate_required([:order_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.order_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.order_key}
  end
end
