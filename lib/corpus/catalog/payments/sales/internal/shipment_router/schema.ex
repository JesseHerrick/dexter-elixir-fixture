defmodule Corpus.Catalog.Payments.Sales.Internal.ShipmentRouter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogpaymentssales_shipment_router" do
    field :shipment_key, :string
    field :priority, :integer, default: 16

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :record_hint, :string
    field :quote_hint, :boolean
    field :batch_hint, :integer
    field :entry_hint, :boolean
    field :account_hint, :integer
    field :shipment_hint, :string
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
      where: row.shipment_key == ^key and row.priority >= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.shipment_key}
  end
end
