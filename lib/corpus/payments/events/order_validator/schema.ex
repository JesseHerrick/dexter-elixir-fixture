defmodule Corpus.Payments.Events.OrderValidator.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "paymentsevents_order_validator" do
    field :order_key, :string
    field :priority, :integer, default: 16
    field :labels, {:array, :string}, default: []
    field :claim_hint, :string
    field :ticket_hint, :string
    field :route_hint, :integer
    field :record_hint, :integer
    field :entry_hint, :boolean
    field :invoice_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:order_key, :priority])
    |> validate_required([:order_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.order_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.order_key}
  end
end
