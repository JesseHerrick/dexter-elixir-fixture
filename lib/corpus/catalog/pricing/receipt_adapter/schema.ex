defmodule Corpus.Catalog.Pricing.ReceiptAdapter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogpricing_receipt_adapter" do
    field :receipt_key, :string
    field :priority, :integer, default: 4

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :ticket_hint, :integer
    field :invoice_hint, :boolean
    field :quote_hint, :integer
    field :account_hint, :string
    field :order_hint, :integer
    field :credit_hint, :integer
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
      order_by: [asc: row.priority],
      select: {row.id, row.receipt_key}
  end
end
