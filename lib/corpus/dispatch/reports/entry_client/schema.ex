defmodule Corpus.Dispatch.Reports.EntryClient.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "dispatchreports_entry_client" do
    field :entry_key, :string
    field :priority, :integer, default: 14
    field :labels, {:array, :string}, default: []
    field :quote_hint, :boolean
    field :credit_hint, :boolean
    field :record_hint, :string
    field :route_hint, :integer
    field :parcel_hint, :string
    field :charge_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:entry_key, :priority])
    |> validate_required([:entry_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.entry_key == ^key and row.priority >= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.entry_key}
  end
end
