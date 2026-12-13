defmodule Corpus.Catalog.Pricing.Events.ChargeAdapter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogpricingevents_charge_adapter" do
    field :charge_key, :string
    field :priority, :integer, default: 11
    field :labels, {:array, :string}, default: []
    field :entry_hint, :string
    field :budget_hint, :string
    field :quote_hint, :string
    field :shipment_hint, :integer
    field :receipt_hint, :boolean
    field :route_hint, :integer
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
