defmodule Corpus.Catalog.Catalog.Reports.ChargeFilter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogcatalogreports_charge_filter" do
    field :charge_key, :string
    field :priority, :integer, default: 11
    field :labels, {:array, :string}, default: []
    field :budget_hint, :boolean
    field :claim_hint, :integer
    field :shipment_hint, :boolean
    field :record_hint, :boolean
    field :account_hint, :boolean
    field :receipt_hint, :boolean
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
      order_by: [asc: row.priority],
      select: {row.id, row.charge_key}
  end
end
