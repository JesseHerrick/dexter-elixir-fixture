defmodule Corpus.Payments.QuoteReader.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "payments_quote_reader" do
    field :quote_key, :string
    field :priority, :integer, default: 15
    field :labels, {:array, :string}, default: []
    field :address_hint, :string
    field :budget_hint, :integer
    field :shipment_hint, :integer
    field :parcel_hint, :integer
    field :route_hint, :string
    field :quote_hint, :string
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
      where: row.quote_key == ^key and row.priority >= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.quote_key}
  end
end
