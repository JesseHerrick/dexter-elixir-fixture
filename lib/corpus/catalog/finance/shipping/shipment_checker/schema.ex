defmodule Corpus.Catalog.Finance.Shipping.ShipmentChecker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogfinanceshipping_shipment_checker" do
    field :shipment_key, :string
    field :priority, :integer, default: 5

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :cart_hint, :integer
    field :shipment_hint, :integer
    field :quote_hint, :integer
    field :ticket_hint, :boolean
    field :account_hint, :string
    field :item_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:shipment_key, :priority])
    |> validate_required([:shipment_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.shipment_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.shipment_key}
  end
end
