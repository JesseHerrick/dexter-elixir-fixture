defmodule Corpus.Catalog.Dispatch.Sales.CreditMapper.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogdispatchsales_credit_mapper" do
    field :credit_key, :string
    field :priority, :integer, default: 5
    field :labels, {:array, :string}, default: []
    field :charge_hint, :integer
    field :account_hint, :boolean
    field :claim_hint, :string
    field :batch_hint, :boolean
    field :record_hint, :integer
    field :budget_hint, :boolean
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
      where: row.credit_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.credit_key}
  end
end
