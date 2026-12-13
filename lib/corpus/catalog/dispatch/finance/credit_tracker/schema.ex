defmodule Corpus.Catalog.Dispatch.Finance.CreditTracker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogdispatchfinance_credit_tracker" do
    field :credit_key, :string
    field :priority, :integer, default: 8
    field :labels, {:array, :string}, default: []
    field :cart_hint, :boolean
    field :account_hint, :integer
    field :credit_hint, :string
    field :receipt_hint, :integer
    field :batch_hint, :boolean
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
