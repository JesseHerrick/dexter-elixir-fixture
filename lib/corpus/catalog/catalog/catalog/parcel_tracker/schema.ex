defmodule Corpus.Catalog.Catalog.Catalog.ParcelTracker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogcatalogcatalog_parcel_tracker" do
    field :parcel_key, :string
    field :priority, :integer, default: 0

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :cart_hint, :integer
    field :shipment_hint, :boolean
    field :account_hint, :integer
    field :batch_hint, :boolean
    field :address_hint, :string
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
      where: row.parcel_key == ^key and row.priority >= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.parcel_key}
  end
end
