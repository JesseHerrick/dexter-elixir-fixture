defmodule Corpus.Inventory.Support.Shared.Archive.QuoteWriter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "inventorysupport_quote_writer" do
    field :quote_key, :string
    field :priority, :integer, default: 1
    field :labels, {:array, :string}, default: []
    field :shipment_hint, :string
    field :ticket_hint, :boolean
    field :claim_hint, :string
    field :entry_hint, :string
    field :address_hint, :string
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
      where: row.quote_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.quote_key}
  end
end
