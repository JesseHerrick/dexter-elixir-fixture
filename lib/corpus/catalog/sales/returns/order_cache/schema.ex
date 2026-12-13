defmodule Corpus.Catalog.Sales.Returns.OrderCache.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsalesreturns_order_cache" do
    field :order_key, :string
    field :priority, :integer, default: 9

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :budget_hint, :string
    field :charge_hint, :integer
    field :quote_hint, :string
    field :route_hint, :integer
    field :order_hint, :boolean
    field :invoice_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:order_key, :priority])
    |> validate_required([:order_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.order_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.order_key}
  end
end
