defmodule Corpus.Inventory.Catalog.Analytics.BudgetMapper.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "inventorycatalog_budget_mapper" do
    field :budget_key, :string
    field :priority, :integer, default: 2

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :shipment_hint, :string
    field :route_hint, :boolean
    field :claim_hint, :integer
    field :record_hint, :integer
    field :item_hint, :boolean
    field :address_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:budget_key, :priority])
    |> validate_required([:budget_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.budget_key == ^key and row.priority >= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.budget_key}
  end
end
