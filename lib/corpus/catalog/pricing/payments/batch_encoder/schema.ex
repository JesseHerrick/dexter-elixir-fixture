defmodule Corpus.Catalog.Pricing.Payments.BatchEncoder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogpricingpayments_batch_encoder" do
    field :batch_key, :string
    field :priority, :integer, default: 12
    field :labels, {:array, :string}, default: []
    field :parcel_hint, :boolean
    field :receipt_hint, :boolean
    field :cart_hint, :string
    field :address_hint, :string
    field :budget_hint, :string
    field :ticket_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:batch_key, :priority])
    |> validate_required([:batch_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.batch_key == ^key and row.priority >= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.batch_key}
  end
end
