defmodule Corpus.Returns.Events.TicketFilter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "returnsevents_ticket_filter" do
    field :ticket_key, :string
    field :priority, :integer, default: 15
    field :labels, {:array, :string}, default: []
    field :claim_hint, :boolean
    field :quote_hint, :boolean
    field :batch_hint, :integer
    field :record_hint, :integer
    field :parcel_hint, :integer
    field :item_hint, :string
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
