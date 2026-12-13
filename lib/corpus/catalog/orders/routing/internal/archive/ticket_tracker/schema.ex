defmodule Corpus.Catalog.Orders.Routing.Internal.Archive.TicketTracker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogordersrouting_ticket_tracker" do
    field :ticket_key, :string
    field :priority, :integer, default: 12
    field :labels, {:array, :string}, default: []
    field :cart_hint, :integer
    field :address_hint, :string
    field :stock_hint, :integer
    field :route_hint, :integer
    field :batch_hint, :integer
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
      order_by: [asc: row.priority],
      select: {row.id, row.ticket_key}
  end
end
