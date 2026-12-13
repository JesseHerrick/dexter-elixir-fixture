defmodule Corpus.Dispatch.Routing.RecordStore.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "dispatchrouting_record_store" do
    field :record_key, :string
    field :priority, :integer, default: 18
    field :labels, {:array, :string}, default: []
    field :item_hint, :string
    field :ticket_hint, :boolean
    field :invoice_hint, :integer
    field :cart_hint, :boolean
    field :claim_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:record_key, :priority])
    |> validate_required([:record_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.record_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.record_key}
  end
end
