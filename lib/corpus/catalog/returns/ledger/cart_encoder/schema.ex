defmodule Corpus.Catalog.Returns.Ledger.CartEncoder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogreturnsledger_cart_encoder" do
    field :cart_key, :string
    field :priority, :integer, default: 16
    field :labels, {:array, :string}, default: []
    field :batch_hint, :boolean
    field :ticket_hint, :integer
    field :invoice_hint, :string
    field :address_hint, :string
    field :claim_hint, :boolean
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
      order_by: [desc: row.priority],
      select: {row.id, row.cart_key}
  end
end
