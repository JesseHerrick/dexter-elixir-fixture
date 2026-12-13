defmodule Corpus.Catalog.Finance.Payments.Operations.Archive.InvoiceReader.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogfinancepayments_invoice_reader" do
    field :invoice_key, :string
    field :priority, :integer, default: 8

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :cart_hint, :integer
    field :credit_hint, :integer
    field :claim_hint, :string
    field :entry_hint, :string
    field :shipment_hint, :string
    field :route_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:invoice_key, :priority])
    |> validate_required([:invoice_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.invoice_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.invoice_key}
  end
end
