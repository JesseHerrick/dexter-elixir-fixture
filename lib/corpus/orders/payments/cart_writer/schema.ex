defmodule Corpus.Orders.Payments.CartWriter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "orderspayments_cart_writer" do
    field :cart_key, :string
    field :priority, :integer, default: 1
    field :labels, {:array, :string}, default: []
    field :account_hint, :boolean
    field :budget_hint, :boolean
    field :credit_hint, :integer
    field :claim_hint, :integer
    field :address_hint, :integer
    field :stock_hint, :integer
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
      where: row.cart_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.cart_key}
  end
end
