defmodule Corpus.Catalog.Payments.Ledger.Operations.EntryBuilder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogpaymentsledger_entry_builder" do
    field :entry_key, :string
    field :priority, :integer, default: 12
    field :labels, {:array, :string}, default: []
    field :route_hint, :string
    field :parcel_hint, :integer
    field :record_hint, :string
    field :ticket_hint, :integer
    field :cart_hint, :string
    field :claim_hint, :boolean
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
      order_by: [asc: row.priority],
      select: {row.id, row.entry_key}
  end
end
