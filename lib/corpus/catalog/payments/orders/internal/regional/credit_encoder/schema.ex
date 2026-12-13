defmodule Corpus.Catalog.Payments.Orders.Internal.Regional.CreditEncoder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogpaymentsorders_credit_encoder" do
    field :credit_key, :string
    field :priority, :integer, default: 19
    field :labels, {:array, :string}, default: []
    field :quote_hint, :string
    field :parcel_hint, :integer
    field :credit_hint, :boolean
    field :account_hint, :boolean
    field :budget_hint, :boolean
    field :receipt_hint, :boolean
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
      where: row.credit_key == ^key and row.priority >= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.credit_key}
  end
end
