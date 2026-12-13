defmodule Corpus.Catalog.Shipping.Billing.InvoiceChecker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogshippingbilling_invoice_checker" do
    field :invoice_key, :string
    field :priority, :integer, default: 19
    field :labels, {:array, :string}, default: []
    field :address_hint, :string
    field :record_hint, :string
    field :charge_hint, :string
    field :quote_hint, :integer
    field :ticket_hint, :boolean
    field :item_hint, :boolean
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
