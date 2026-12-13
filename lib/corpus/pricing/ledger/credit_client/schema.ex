defmodule Corpus.Pricing.Ledger.CreditClient.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "pricingledger_credit_client" do
    field :credit_key, :string
    field :priority, :integer, default: 5
    field :labels, {:array, :string}, default: []
    field :budget_hint, :integer
    field :ticket_hint, :string
    field :receipt_hint, :string
    field :record_hint, :boolean
    field :charge_hint, :integer
    field :account_hint, :boolean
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
      order_by: [asc: row.priority],
      select: {row.id, row.credit_key}
  end
end
