defmodule Corpus.Catalog.Sales.Shipping.InvoiceFormatter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsalesshipping_invoice_formatter" do
    field :invoice_key, :string
    field :priority, :integer, default: 13
    field :labels, {:array, :string}, default: []
    field :shipment_hint, :integer
    field :record_hint, :boolean
    field :invoice_hint, :integer
    field :stock_hint, :string
    field :budget_hint, :string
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
      where: row.invoice_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.invoice_key}
  end
end
