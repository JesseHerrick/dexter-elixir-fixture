defmodule Corpus.Catalog.Sales.Shipping.ParcelEncoder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsalesshipping_parcel_encoder" do
    field :parcel_key, :string
    field :priority, :integer, default: 5

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :credit_hint, :integer
    field :entry_hint, :string
    field :address_hint, :boolean
    field :route_hint, :integer
    field :stock_hint, :integer
    field :budget_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:parcel_key, :priority])
    |> validate_required([:parcel_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.parcel_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.parcel_key}
  end
end
