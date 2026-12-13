defmodule Corpus.Payments.Payments.ClaimFormatter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "paymentspayments_claim_formatter" do
    field :claim_key, :string
    field :priority, :integer, default: 12
    field :labels, {:array, :string}, default: []
    field :invoice_hint, :boolean
    field :batch_hint, :boolean
    field :address_hint, :string
    field :claim_hint, :integer
    field :receipt_hint, :integer
    field :budget_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:claim_key, :priority])
    |> validate_required([:claim_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.claim_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.claim_key}
  end
end
