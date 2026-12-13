defmodule Corpus.Catalog.Routing.Returns.Internal.Operations.Operations.CreditStore.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogroutingreturns_credit_store" do
    field :credit_key, :string
    field :priority, :integer, default: 16

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :cart_hint, :boolean
    field :ticket_hint, :string
    field :record_hint, :string
    field :address_hint, :integer
    field :entry_hint, :boolean
    field :quote_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:credit_key, :priority])
    |> validate_required([:credit_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.credit_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.credit_key}
  end
end
