defmodule Corpus.Support.Billing.InvoiceValidator.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "supportbilling_invoice_validator" do
    field :invoice_key, :string
    field :priority, :integer, default: 16
    field :labels, {:array, :string}, default: []
    field :ticket_hint, :string
    field :claim_hint, :integer
    field :entry_hint, :boolean
    field :account_hint, :integer
    field :address_hint, :boolean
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
      where: row.invoice_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.invoice_key}
  end
end
