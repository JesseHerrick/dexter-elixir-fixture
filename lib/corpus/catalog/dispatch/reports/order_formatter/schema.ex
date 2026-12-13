defmodule Corpus.Catalog.Dispatch.Reports.OrderFormatter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogdispatchreports_order_formatter" do
    field :order_key, :string
    field :priority, :integer, default: 3

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :address_hint, :boolean
    field :order_hint, :boolean
    field :route_hint, :string
    field :invoice_hint, :boolean
    field :batch_hint, :integer
    field :record_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:order_key, :priority])
    |> validate_required([:order_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.order_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.order_key}
  end
end
