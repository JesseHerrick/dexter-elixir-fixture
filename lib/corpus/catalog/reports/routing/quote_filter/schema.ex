defmodule Corpus.Catalog.Reports.Routing.QuoteFilter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogreportsrouting_quote_filter" do
    field :quote_key, :string
    field :priority, :integer, default: 4
    field :labels, {:array, :string}, default: []
    field :invoice_hint, :integer
    field :budget_hint, :integer
    field :item_hint, :string
    field :receipt_hint, :boolean
    field :order_hint, :string
    field :account_hint, :boolean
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
      order_by: [asc: row.priority],
      select: {row.id, row.quote_key}
  end
end
