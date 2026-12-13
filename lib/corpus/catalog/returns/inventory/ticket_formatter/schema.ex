defmodule Corpus.Catalog.Returns.Inventory.TicketFormatter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogreturnsinventory_ticket_formatter" do
    field :ticket_key, :string
    field :priority, :integer, default: 12
    field :labels, {:array, :string}, default: []
    field :parcel_hint, :boolean
    field :charge_hint, :boolean
    field :account_hint, :boolean
    field :invoice_hint, :boolean
    field :shipment_hint, :boolean
    field :credit_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:ticket_key, :priority])
    |> validate_required([:ticket_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.ticket_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.ticket_key}
  end
end
