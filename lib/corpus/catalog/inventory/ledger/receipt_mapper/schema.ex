defmodule Corpus.Catalog.Inventory.Ledger.ReceiptMapper.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "cataloginventoryledger_receipt_mapper" do
    field :receipt_key, :string
    field :priority, :integer, default: 7

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :stock_hint, :boolean
    field :order_hint, :boolean
    field :account_hint, :boolean
    field :parcel_hint, :boolean
    field :quote_hint, :string
    field :address_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:receipt_key, :priority])
    |> validate_required([:receipt_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.receipt_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.receipt_key}
  end
end
