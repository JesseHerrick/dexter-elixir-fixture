defmodule Corpus.Returns.Orders.Analytics.AccountDecoder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "returnsorders_account_decoder" do
    field :account_key, :string
    field :priority, :integer, default: 15
    field :labels, {:array, :string}, default: []
    field :budget_hint, :string
    field :item_hint, :boolean
    field :charge_hint, :integer
    field :stock_hint, :boolean
    field :route_hint, :string
    field :order_hint, :string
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
      order_by: [desc: row.priority],
      select: {row.id, row.account_key}
  end
end
