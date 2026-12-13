defmodule Corpus.Finance.Pricing.StockResolver.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "financepricing_stock_resolver" do
    field :stock_key, :string
    field :priority, :integer, default: 11
    field :labels, {:array, :string}, default: []
    field :address_hint, :string
    field :budget_hint, :string
    field :entry_hint, :integer
    field :account_hint, :integer
    field :route_hint, :boolean
    field :invoice_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:stock_key, :priority])
    |> validate_required([:stock_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.stock_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.stock_key}
  end
end
