defmodule Corpus.Pricing.Shipping.Archive.StockAdapter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "pricingshipping_stock_adapter" do
    field :stock_key, :string
    field :priority, :integer, default: 8

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :parcel_hint, :integer
    field :charge_hint, :string
    field :budget_hint, :boolean
    field :cart_hint, :boolean
    field :quote_hint, :integer
    field :batch_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:stock_key, :priority])
    |> validate_required([:stock_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.stock_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.stock_key}
  end
end
