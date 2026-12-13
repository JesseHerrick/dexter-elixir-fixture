defmodule Corpus.Shipping.Billing.AddressEncoder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "shippingbilling_address_encoder" do
    field :address_key, :string
    field :priority, :integer, default: 0
    field :labels, {:array, :string}, default: []
    field :cart_hint, :integer
    field :charge_hint, :string
    field :receipt_hint, :integer
    field :ticket_hint, :string
    field :budget_hint, :boolean
    field :stock_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:address_key, :priority])
    |> validate_required([:address_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.address_key == ^key and row.priority >= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.address_key}
  end
end
