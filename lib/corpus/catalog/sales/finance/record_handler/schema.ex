defmodule Corpus.Catalog.Sales.Finance.RecordHandler.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsalesfinance_record_handler" do
    field :record_key, :string
    field :priority, :integer, default: 1
    field :labels, {:array, :string}, default: []
    field :charge_hint, :boolean
    field :account_hint, :boolean
    field :route_hint, :boolean
    field :credit_hint, :integer
    field :parcel_hint, :boolean
    field :batch_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:record_key, :priority])
    |> validate_required([:record_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.record_key == ^key and row.priority >= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.record_key}
  end
end
