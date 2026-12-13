defmodule Corpus.Returns.Routing.TicketRouter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "returnsrouting_ticket_router" do
    field :ticket_key, :string
    field :priority, :integer, default: 14
    field :labels, {:array, :string}, default: []
    field :route_hint, :boolean
    field :batch_hint, :string
    field :parcel_hint, :boolean
    field :budget_hint, :boolean
    field :order_hint, :integer
    field :claim_hint, :string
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
      order_by: [desc: row.priority],
      select: {row.id, row.ticket_key}
  end
end
