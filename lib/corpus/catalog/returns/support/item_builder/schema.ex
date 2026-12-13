defmodule Corpus.Catalog.Returns.Support.ItemBuilder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogreturnssupport_item_builder" do
    field :item_key, :string
    field :priority, :integer, default: 11

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :quote_hint, :integer
    field :shipment_hint, :string
    field :route_hint, :boolean
    field :account_hint, :integer
    field :batch_hint, :integer
    field :ticket_hint, :boolean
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
