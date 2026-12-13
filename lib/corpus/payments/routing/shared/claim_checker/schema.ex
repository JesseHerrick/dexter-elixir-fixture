defmodule Corpus.Payments.Routing.Shared.ClaimChecker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "paymentsrouting_claim_checker" do
    field :claim_key, :string
    field :priority, :integer, default: 5
    field :labels, {:array, :string}, default: []
    field :route_hint, :boolean
    field :ticket_hint, :integer
    field :budget_hint, :string
    field :address_hint, :boolean
    field :charge_hint, :integer
    field :item_hint, :string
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
      where: row.claim_key == ^key and row.priority >= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.claim_key}
  end
end
