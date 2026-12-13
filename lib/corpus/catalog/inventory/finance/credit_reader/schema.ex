defmodule Corpus.Catalog.Inventory.Finance.CreditReader.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "cataloginventoryfinance_credit_reader" do
    field :credit_key, :string
    field :priority, :integer, default: 17
    field :labels, {:array, :string}, default: []
    field :ticket_hint, :string
    field :item_hint, :integer
    field :claim_hint, :boolean
    field :batch_hint, :string
    field :entry_hint, :boolean
    field :parcel_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:credit_key, :priority])
    |> validate_required([:credit_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.credit_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.credit_key}
  end
end
