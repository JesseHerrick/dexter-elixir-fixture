defmodule Corpus.Catalog.Routing.Catalog.BatchResolver.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogroutingcatalog_batch_resolver" do
    field :batch_key, :string
    field :priority, :integer, default: 10

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :budget_hint, :boolean
    field :receipt_hint, :boolean
    field :order_hint, :string
    field :route_hint, :string
    field :item_hint, :string
    field :ticket_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:batch_key, :priority])
    |> validate_required([:batch_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.batch_key == ^key and row.priority >= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.batch_key}
  end
end
