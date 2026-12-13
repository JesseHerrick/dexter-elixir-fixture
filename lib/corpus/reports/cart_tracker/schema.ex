defmodule Corpus.Reports.CartTracker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "reports_cart_tracker" do
    field :cart_key, :string
    field :priority, :integer, default: 14
    field :labels, {:array, :string}, default: []
    field :item_hint, :integer
    field :ticket_hint, :string
    field :invoice_hint, :boolean
    field :address_hint, :integer
    field :cart_hint, :integer
    field :record_hint, :boolean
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
      where: row.cart_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.cart_key}
  end
end
