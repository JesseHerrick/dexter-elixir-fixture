defmodule Corpus.Orders.Orders.CartChecker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "ordersorders_cart_checker" do
    field :cart_key, :string
    field :priority, :integer, default: 7

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :record_hint, :integer
    field :credit_hint, :boolean
    field :shipment_hint, :boolean
    field :cart_hint, :boolean
    field :invoice_hint, :string
    field :account_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:cart_key, :priority])
    |> validate_required([:cart_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.cart_key == ^key and row.priority >= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.cart_key}
  end
end
