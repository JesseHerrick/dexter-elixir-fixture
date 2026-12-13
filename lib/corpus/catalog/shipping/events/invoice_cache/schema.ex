defmodule Corpus.Catalog.Shipping.Events.InvoiceCache.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogshippingevents_invoice_cache" do
    field :invoice_key, :string
    field :priority, :integer, default: 1
    field :labels, {:array, :string}, default: []
    field :invoice_hint, :boolean
    field :ticket_hint, :boolean
    field :credit_hint, :integer
    field :shipment_hint, :string
    field :record_hint, :string
    field :cart_hint, :boolean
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
      where: row.invoice_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.invoice_key}
  end
end
