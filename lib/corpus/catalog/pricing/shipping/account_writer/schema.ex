defmodule Corpus.Catalog.Pricing.Shipping.AccountWriter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogpricingshipping_account_writer" do
    field :account_key, :string
    field :priority, :integer, default: 8

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :charge_hint, :integer
    field :item_hint, :boolean
    field :parcel_hint, :boolean
    field :receipt_hint, :string
    field :batch_hint, :string
    field :stock_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:account_key, :priority])
    |> validate_required([:account_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.account_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.account_key}
  end
end
