defmodule Corpus.Events.Returns.Operations.Regional.TicketPlanner.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "eventsreturns_ticket_planner" do
    field :ticket_key, :string
    field :priority, :integer, default: 0

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :batch_hint, :string
    field :invoice_hint, :string
    field :quote_hint, :integer
    field :receipt_hint, :string
    field :entry_hint, :string
    field :shipment_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:ticket_key, :priority])
    |> validate_required([:ticket_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.ticket_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.ticket_key}
  end
end
