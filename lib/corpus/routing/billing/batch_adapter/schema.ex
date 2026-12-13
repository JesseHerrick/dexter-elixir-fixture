defmodule Corpus.Routing.Billing.BatchAdapter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "routingbilling_batch_adapter" do
    field :batch_key, :string
    field :priority, :integer, default: 14
    field :labels, {:array, :string}, default: []
    field :cart_hint, :boolean
    field :batch_hint, :string
    field :account_hint, :boolean
    field :claim_hint, :string
    field :invoice_hint, :string
    field :parcel_hint, :boolean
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
      where: row.batch_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.batch_key}
  end
end
