defmodule Corpus.Support.Billing.Regional.Regional.AccountChecker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "supportbilling_account_checker" do
    field :account_key, :string
    field :priority, :integer, default: 15
    field :labels, {:array, :string}, default: []
    field :parcel_hint, :boolean
    field :order_hint, :string
    field :batch_hint, :string
    field :stock_hint, :string
    field :address_hint, :boolean
    field :receipt_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:account_key, :priority])
    |> validate_required([:account_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.account_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.account_key}
  end
end
