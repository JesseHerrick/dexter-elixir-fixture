defmodule Corpus.Reports.Events.RouteCache.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "reportsevents_route_cache" do
    field :route_key, :string
    field :priority, :integer, default: 17

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :receipt_hint, :integer
    field :entry_hint, :integer
    field :claim_hint, :string
    field :credit_hint, :boolean
    field :stock_hint, :string
    field :record_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:route_key, :priority])
    |> validate_required([:route_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.route_key == ^key and row.priority >= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.route_key}
  end
end
