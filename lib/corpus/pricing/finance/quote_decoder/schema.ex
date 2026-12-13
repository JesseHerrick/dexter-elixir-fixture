defmodule Corpus.Pricing.Finance.QuoteDecoder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "pricingfinance_quote_decoder" do
    field :quote_key, :string
    field :priority, :integer, default: 0
    field :labels, {:array, :string}, default: []
    field :route_hint, :boolean
    field :cart_hint, :string
    field :address_hint, :integer
    field :item_hint, :string
    field :parcel_hint, :string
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
      where: row.quote_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.quote_key}
  end
end
