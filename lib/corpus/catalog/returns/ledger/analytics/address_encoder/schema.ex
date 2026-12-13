defmodule Corpus.Catalog.Returns.Ledger.Analytics.AddressEncoder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogreturnsledger_address_encoder" do
    field :address_key, :string
    field :priority, :integer, default: 3

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :quote_hint, :integer
    field :entry_hint, :boolean
    field :order_hint, :integer
    field :record_hint, :integer
    field :shipment_hint, :string
    field :receipt_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:address_key, :priority])
    |> validate_required([:address_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.address_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.address_key}
  end
end
