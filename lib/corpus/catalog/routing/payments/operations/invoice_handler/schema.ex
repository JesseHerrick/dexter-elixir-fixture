defmodule Corpus.Catalog.Routing.Payments.Operations.InvoiceHandler.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogroutingpayments_invoice_handler" do
    field :invoice_key, :string
    field :priority, :integer, default: 10
    field :labels, {:array, :string}, default: []
    field :parcel_hint, :integer
    field :ticket_hint, :boolean
    field :item_hint, :boolean
    field :address_hint, :integer
    field :cart_hint, :integer
    field :order_hint, :integer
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
