defmodule Corpus.Catalog.Billing.Billing.BatchCache.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogbillingbilling_batch_cache" do
    field :batch_key, :string
    field :priority, :integer, default: 2
    field :labels, {:array, :string}, default: []
    field :invoice_hint, :integer
    field :route_hint, :boolean
    field :record_hint, :integer
    field :shipment_hint, :boolean
    field :budget_hint, :integer
    field :entry_hint, :string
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
      order_by: [desc: row.priority],
      select: {row.id, row.batch_key}
  end
end
