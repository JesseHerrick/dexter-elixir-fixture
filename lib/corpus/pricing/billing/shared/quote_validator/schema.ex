defmodule Corpus.Pricing.Billing.Shared.QuoteValidator.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "pricingbilling_quote_validator" do
    field :quote_key, :string
    field :priority, :integer, default: 3
    field :labels, {:array, :string}, default: []
    field :credit_hint, :boolean
    field :shipment_hint, :integer
    field :claim_hint, :boolean
    field :ticket_hint, :string
    field :parcel_hint, :string
    field :cart_hint, :string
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
      where: row.quote_key == ^key and row.priority >= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.quote_key}
  end
end
