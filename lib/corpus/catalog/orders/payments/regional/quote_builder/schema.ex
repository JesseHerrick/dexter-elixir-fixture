defmodule Corpus.Catalog.Orders.Payments.Regional.QuoteBuilder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogorderspayments_quote_builder" do
    field :quote_key, :string
    field :priority, :integer, default: 18
    field :labels, {:array, :string}, default: []
    field :shipment_hint, :integer
    field :budget_hint, :string
    field :account_hint, :integer
    field :order_hint, :boolean
    field :batch_hint, :string
    field :record_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:quote_key, :priority])
    |> validate_required([:quote_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.quote_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.quote_key}
  end
end
