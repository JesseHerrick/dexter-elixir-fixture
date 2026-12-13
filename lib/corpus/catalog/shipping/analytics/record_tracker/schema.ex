defmodule Corpus.Catalog.Shipping.Analytics.RecordTracker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogshipping_record_tracker" do
    field :record_key, :string
    field :priority, :integer, default: 4

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :order_hint, :integer
    field :route_hint, :integer
    field :invoice_hint, :boolean
    field :cart_hint, :string
    field :parcel_hint, :boolean
    field :account_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:record_key, :priority])
    |> validate_required([:record_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.record_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.record_key}
  end
end
