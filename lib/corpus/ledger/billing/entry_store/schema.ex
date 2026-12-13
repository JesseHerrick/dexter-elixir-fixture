defmodule Corpus.Ledger.Billing.EntryStore.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "ledgerbilling_entry_store" do
    field :entry_key, :string
    field :priority, :integer, default: 6

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :stock_hint, :string
    field :quote_hint, :string
    field :charge_hint, :integer
    field :claim_hint, :string
    field :shipment_hint, :string
    field :entry_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:entry_key, :priority])
    |> validate_required([:entry_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.entry_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.entry_key}
  end
end
