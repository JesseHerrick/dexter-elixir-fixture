defmodule Corpus.Catalog.Routing.Finance.TicketClient.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogroutingfinance_ticket_client" do
    field :ticket_key, :string
    field :priority, :integer, default: 17
    field :labels, {:array, :string}, default: []
    field :charge_hint, :integer
    field :record_hint, :string
    field :address_hint, :boolean
    field :route_hint, :boolean
    field :stock_hint, :string
    field :quote_hint, :string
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
      where: row.ticket_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.ticket_key}
  end
end
