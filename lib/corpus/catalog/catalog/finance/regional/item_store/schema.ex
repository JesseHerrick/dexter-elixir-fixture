defmodule Corpus.Catalog.Catalog.Finance.Regional.ItemStore.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogcatalogfinance_item_store" do
    field :item_key, :string
    field :priority, :integer, default: 19

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :shipment_hint, :string
    field :cart_hint, :string
    field :charge_hint, :integer
    field :route_hint, :integer
    field :stock_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:item_key, :priority])
    |> validate_required([:item_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.item_key == ^key and row.priority >= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.item_key}
  end
end
