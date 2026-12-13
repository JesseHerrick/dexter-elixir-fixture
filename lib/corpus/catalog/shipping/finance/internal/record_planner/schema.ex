defmodule Corpus.Catalog.Shipping.Finance.Internal.RecordPlanner.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogshippingfinance_record_planner" do
    field :record_key, :string
    field :priority, :integer, default: 17

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :receipt_hint, :integer
    field :credit_hint, :boolean
    field :record_hint, :integer
    field :charge_hint, :string
    field :invoice_hint, :string
    field :shipment_hint, :integer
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
      order_by: [asc: row.priority],
      select: {row.id, row.record_key}
  end
end
