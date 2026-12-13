defmodule Corpus.Inventory.Returns.Internal.AddressReader.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "inventoryreturns_address_reader" do
    field :address_key, :string
    field :priority, :integer, default: 14
    field :labels, {:array, :string}, default: []
    field :account_hint, :integer
    field :entry_hint, :integer
    field :invoice_hint, :integer
    field :record_hint, :integer
    field :parcel_hint, :string
    field :route_hint, :integer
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
      order_by: [asc: row.priority],
      select: {row.id, row.address_key}
  end
end
