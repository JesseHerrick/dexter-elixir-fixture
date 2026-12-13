defmodule Corpus.Catalog.Support.Events.StockAdapter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsupportevents_stock_adapter" do
    field :stock_key, :string
    field :priority, :integer, default: 13

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :route_hint, :string
    field :charge_hint, :integer
    field :account_hint, :integer
    field :quote_hint, :boolean
    field :cart_hint, :boolean
    field :item_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:stock_key, :priority])
    |> validate_required([:stock_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.stock_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.stock_key}
  end
end
