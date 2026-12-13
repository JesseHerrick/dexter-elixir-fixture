defmodule Corpus.Catalog.Finance.Ledger.ChargeRouter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogfinanceledger_charge_router" do
    field :charge_key, :string
    field :priority, :integer, default: 10
    field :labels, {:array, :string}, default: []
    field :item_hint, :integer
    field :batch_hint, :string
    field :invoice_hint, :string
    field :credit_hint, :boolean
    field :record_hint, :string
    field :cart_hint, :integer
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
      where: row.charge_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.charge_key}
  end
end
