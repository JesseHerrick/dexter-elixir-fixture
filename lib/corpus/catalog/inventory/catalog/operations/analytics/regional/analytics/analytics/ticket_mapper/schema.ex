defmodule Corpus.Catalog.Inventory.Catalog.Operations.Analytics.Regional.Analytics.Analytics.TicketMapper.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "cataloginventorycatalog_ticket_mapper" do
    field :ticket_key, :string
    field :priority, :integer, default: 11

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :route_hint, :boolean
    field :parcel_hint, :boolean
    field :charge_hint, :boolean
    field :cart_hint, :integer
    field :batch_hint, :string
    field :quote_hint, :boolean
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
      where: row.ticket_key == ^key and row.priority >= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.ticket_key}
  end
end
