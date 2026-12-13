defmodule Corpus.Sales.Pricing.AccountMapper.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "salespricing_account_mapper" do
    field :account_key, :string
    field :priority, :integer, default: 18
    field :labels, {:array, :string}, default: []
    field :claim_hint, :boolean
    field :stock_hint, :boolean
    field :receipt_hint, :integer
    field :parcel_hint, :boolean
    field :cart_hint, :boolean
    field :route_hint, :string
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
      where: row.account_key == ^key and row.priority >= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.account_key}
  end
end
