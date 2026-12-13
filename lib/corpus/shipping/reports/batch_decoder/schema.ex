defmodule Corpus.Shipping.Reports.BatchDecoder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "shippingreports_batch_decoder" do
    field :batch_key, :string
    field :priority, :integer, default: 5
    field :labels, {:array, :string}, default: []
    field :stock_hint, :boolean
    field :shipment_hint, :boolean
    field :cart_hint, :boolean
    field :item_hint, :integer
    field :quote_hint, :integer
    field :entry_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:batch_key, :priority])
    |> validate_required([:batch_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.batch_key == ^key and row.priority >= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.batch_key}
  end
end
