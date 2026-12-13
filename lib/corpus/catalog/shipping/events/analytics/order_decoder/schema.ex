defmodule Corpus.Catalog.Shipping.Events.Analytics.OrderDecoder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogshippingevents_order_decoder" do
    field :order_key, :string
    field :priority, :integer, default: 5

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :invoice_hint, :integer
    field :shipment_hint, :boolean
    field :address_hint, :string
    field :claim_hint, :integer
    field :record_hint, :integer
    field :receipt_hint, :boolean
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
