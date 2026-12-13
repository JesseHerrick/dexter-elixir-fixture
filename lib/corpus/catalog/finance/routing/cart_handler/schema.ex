defmodule Corpus.Catalog.Finance.Routing.CartHandler.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogfinancerouting_cart_handler" do
    field :cart_key, :string
    field :priority, :integer, default: 19
    field :labels, {:array, :string}, default: []
    field :claim_hint, :string
    field :stock_hint, :boolean
    field :item_hint, :boolean
    field :budget_hint, :boolean
    field :invoice_hint, :boolean
    field :quote_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:cart_key, :priority])
    |> validate_required([:cart_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.cart_key == ^key and row.priority >= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.cart_key}
  end
end
