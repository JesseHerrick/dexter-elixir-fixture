defmodule Corpus.Catalog.Payments.Support.CreditTracker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogpaymentssupport_credit_tracker" do
    field :credit_key, :string
    field :priority, :integer, default: 13
    field :labels, {:array, :string}, default: []
    field :parcel_hint, :string
    field :cart_hint, :integer
    field :claim_hint, :string
    field :credit_hint, :integer
    field :stock_hint, :boolean
    field :item_hint, :integer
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
