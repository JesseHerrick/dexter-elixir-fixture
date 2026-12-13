defmodule Corpus.Catalog.Pricing.Payments.StockCache.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogpricingpayments_stock_cache" do
    field :stock_key, :string
    field :priority, :integer, default: 11
    field :labels, {:array, :string}, default: []
    field :parcel_hint, :string
    field :ticket_hint, :string
    field :record_hint, :integer
    field :address_hint, :boolean
    field :invoice_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:stock_key, :priority])
    |> validate_required([:stock_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.stock_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.stock_key}
  end
end
