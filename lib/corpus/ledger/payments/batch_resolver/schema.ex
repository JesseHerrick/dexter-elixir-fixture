defmodule Corpus.Ledger.Payments.BatchResolver.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "ledgerpayments_batch_resolver" do
    field :batch_key, :string
    field :priority, :integer, default: 2
    field :labels, {:array, :string}, default: []
    field :address_hint, :boolean
    field :entry_hint, :integer
    field :record_hint, :boolean
    field :credit_hint, :integer
    field :route_hint, :integer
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
      where: row.batch_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.batch_key}
  end
end
