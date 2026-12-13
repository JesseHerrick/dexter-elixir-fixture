defmodule Corpus.Catalog.Reports.Events.QuoteWriter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogreportsevents_quote_writer" do
    field :quote_key, :string
    field :priority, :integer, default: 1

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :entry_hint, :integer
    field :quote_hint, :boolean
    field :route_hint, :boolean
    field :account_hint, :integer
    field :parcel_hint, :string
    field :ticket_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:quote_key, :priority])
    |> validate_required([:quote_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.quote_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.quote_key}
  end
end
