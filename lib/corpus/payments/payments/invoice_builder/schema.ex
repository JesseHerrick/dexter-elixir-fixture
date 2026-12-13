defmodule Corpus.Payments.Payments.InvoiceBuilder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "paymentspayments_invoice_builder" do
    field :invoice_key, :string
    field :priority, :integer, default: 12
    field :labels, {:array, :string}, default: []
    field :claim_hint, :integer
    field :cart_hint, :integer
    field :item_hint, :boolean
    field :account_hint, :boolean
    field :quote_hint, :boolean
    field :parcel_hint, :string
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
      order_by: [asc: row.priority],
      select: {row.id, row.invoice_key}
  end
end
