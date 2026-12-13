defmodule Corpus.Catalog.Billing.Pricing.Regional.Regional.BatchClient.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogbillingpricing_batch_client" do
    field :batch_key, :string
    field :priority, :integer, default: 6
    field :labels, {:array, :string}, default: []
    field :quote_hint, :string
    field :ticket_hint, :integer
    field :order_hint, :string
    field :shipment_hint, :integer
    field :item_hint, :string
    field :address_hint, :string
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
      where: row.batch_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.batch_key}
  end
end
