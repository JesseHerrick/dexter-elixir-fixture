defmodule Corpus.Events.Inventory.InvoiceChecker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "eventsinventory_invoice_checker" do
    field :invoice_key, :string
    field :priority, :integer, default: 14

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :claim_hint, :integer
    field :address_hint, :integer
    field :entry_hint, :string
    field :account_hint, :integer
    field :invoice_hint, :string
    field :receipt_hint, :integer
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
      where: row.invoice_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.invoice_key}
  end
end
