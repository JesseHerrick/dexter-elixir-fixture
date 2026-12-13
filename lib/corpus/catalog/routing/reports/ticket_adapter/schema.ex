defmodule Corpus.Catalog.Routing.Reports.TicketAdapter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogroutingreports_ticket_adapter" do
    field :ticket_key, :string
    field :priority, :integer, default: 3
    field :labels, {:array, :string}, default: []
    field :stock_hint, :integer
    field :invoice_hint, :boolean
    field :address_hint, :boolean
    field :charge_hint, :string
    field :item_hint, :integer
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
      where: row.ticket_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.ticket_key}
  end
end
