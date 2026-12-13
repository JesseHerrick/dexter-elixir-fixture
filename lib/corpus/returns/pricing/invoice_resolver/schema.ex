defmodule Corpus.Returns.Pricing.InvoiceResolver.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "returnspricing_invoice_resolver" do
    field :invoice_key, :string
    field :priority, :integer, default: 7
    field :labels, {:array, :string}, default: []
    field :order_hint, :string
    field :quote_hint, :string
    field :shipment_hint, :integer
    field :record_hint, :string
    field :entry_hint, :boolean
    field :stock_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:invoice_key, :priority])
    |> validate_required([:invoice_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.invoice_key == ^key and row.priority >= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.invoice_key}
  end
end
