defmodule Corpus.Catalog.Payments.Billing.CreditAdapter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogpaymentsbilling_credit_adapter" do
    field :credit_key, :string
    field :priority, :integer, default: 18
    field :labels, {:array, :string}, default: []
    field :shipment_hint, :integer
    field :budget_hint, :boolean
    field :quote_hint, :integer
    field :charge_hint, :integer
    field :ticket_hint, :boolean
    field :item_hint, :string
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
      where: row.credit_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.credit_key}
  end
end
