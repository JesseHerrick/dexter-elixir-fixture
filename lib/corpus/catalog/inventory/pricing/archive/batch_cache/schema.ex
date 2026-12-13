defmodule Corpus.Catalog.Inventory.Pricing.Archive.BatchCache.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "cataloginventorypricing_batch_cache" do
    field :batch_key, :string
    field :priority, :integer, default: 19
    field :labels, {:array, :string}, default: []
    field :stock_hint, :string
    field :address_hint, :integer
    field :record_hint, :integer
    field :claim_hint, :integer
    field :account_hint, :integer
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
