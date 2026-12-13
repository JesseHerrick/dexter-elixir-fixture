defmodule Corpus.Pricing.Billing.CreditRegistry.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "pricingbilling_credit_registry" do
    field :credit_key, :string
    field :priority, :integer, default: 12
    field :labels, {:array, :string}, default: []
    field :quote_hint, :boolean
    field :entry_hint, :boolean
    field :claim_hint, :boolean
    field :ticket_hint, :boolean
    field :invoice_hint, :string
    field :address_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:credit_key, :priority])
    |> validate_required([:credit_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.credit_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.credit_key}
  end
end
