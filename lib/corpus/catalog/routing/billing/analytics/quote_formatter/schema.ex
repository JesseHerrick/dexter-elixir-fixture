defmodule Corpus.Catalog.Routing.Billing.Analytics.QuoteFormatter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogroutingbilling_quote_formatter" do
    field :quote_key, :string
    field :priority, :integer, default: 2
    field :labels, {:array, :string}, default: []
    field :route_hint, :integer
    field :record_hint, :integer
    field :charge_hint, :string
    field :stock_hint, :boolean
    field :cart_hint, :boolean
    field :shipment_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:quote_key, :priority])
    |> validate_required([:quote_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.quote_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.quote_key}
  end
end
