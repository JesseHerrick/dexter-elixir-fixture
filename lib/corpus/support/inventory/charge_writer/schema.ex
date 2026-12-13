defmodule Corpus.Support.Inventory.ChargeWriter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "supportinventory_charge_writer" do
    field :charge_key, :string
    field :priority, :integer, default: 17
    field :labels, {:array, :string}, default: []
    field :batch_hint, :boolean
    field :account_hint, :integer
    field :credit_hint, :string
    field :invoice_hint, :boolean
    field :entry_hint, :integer
    field :order_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:charge_key, :priority])
    |> validate_required([:charge_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.charge_key == ^key and row.priority >= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.charge_key}
  end
end
