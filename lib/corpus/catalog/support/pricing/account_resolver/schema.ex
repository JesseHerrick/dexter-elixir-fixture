defmodule Corpus.Catalog.Support.Pricing.AccountResolver.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsupportpricing_account_resolver" do
    field :account_key, :string
    field :priority, :integer, default: 9

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :item_hint, :boolean
    field :charge_hint, :string
    field :address_hint, :integer
    field :account_hint, :integer
    field :receipt_hint, :boolean
    field :invoice_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:account_key, :priority])
    |> validate_required([:account_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.account_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.account_key}
  end
end
