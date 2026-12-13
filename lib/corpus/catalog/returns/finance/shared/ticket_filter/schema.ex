defmodule Corpus.Catalog.Returns.Finance.Shared.TicketFilter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogreturnsfinance_ticket_filter" do
    field :ticket_key, :string
    field :priority, :integer, default: 0
    field :labels, {:array, :string}, default: []
    field :quote_hint, :string
    field :account_hint, :string
    field :parcel_hint, :boolean
    field :invoice_hint, :boolean
    field :receipt_hint, :boolean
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
      order_by: [asc: row.priority],
      select: {row.id, row.ticket_key}
  end
end
