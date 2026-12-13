defmodule Corpus.Catalog.Finance.Returns.Analytics.Operations.ClaimMapper.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogfinancereturns_claim_mapper" do
    field :claim_key, :string
    field :priority, :integer, default: 10
    field :labels, {:array, :string}, default: []
    field :parcel_hint, :boolean
    field :cart_hint, :string
    field :batch_hint, :integer
    field :entry_hint, :boolean
    field :record_hint, :boolean
    field :quote_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:claim_key, :priority])
    |> validate_required([:claim_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.claim_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.claim_key}
  end
end
