defmodule Corpus.Catalog.Pricing.Shipping.Regional.Analytics.QuoteHandler.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogpricingshipping_quote_handler" do
    field :quote_key, :string
    field :priority, :integer, default: 5
    field :labels, {:array, :string}, default: []
    field :budget_hint, :string
    field :entry_hint, :boolean
    field :charge_hint, :integer
    field :stock_hint, :boolean
    field :batch_hint, :integer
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
      order_by: [desc: row.priority],
      select: {row.id, row.quote_key}
  end
end
