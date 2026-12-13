defmodule Corpus.Catalog.Routing.Pricing.ChargeDecoder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogroutingpricing_charge_decoder" do
    field :charge_key, :string
    field :priority, :integer, default: 3
    field :labels, {:array, :string}, default: []
    field :parcel_hint, :integer
    field :record_hint, :integer
    field :quote_hint, :boolean
    field :claim_hint, :integer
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
      order_by: [desc: row.priority],
      select: {row.id, row.charge_key}
  end
end
