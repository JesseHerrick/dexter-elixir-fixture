defmodule Corpus.Catalog.Orders.Ledger.Shared.TicketWriter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogordersledger_ticket_writer" do
    field :ticket_key, :string
    field :priority, :integer, default: 0
    field :labels, {:array, :string}, default: []
    field :order_hint, :string
    field :record_hint, :boolean
    field :budget_hint, :integer
    field :receipt_hint, :integer
    field :stock_hint, :string
    field :charge_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:ticket_key, :priority])
    |> validate_required([:ticket_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.ticket_key == ^key and row.priority >= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.ticket_key}
  end
end
