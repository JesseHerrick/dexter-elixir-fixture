defmodule Corpus.Catalog.Sales.Shipping.Internal.AccountFilter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsalesshipping_account_filter" do
    field :account_key, :string
    field :priority, :integer, default: 14

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :cart_hint, :boolean
    field :batch_hint, :integer
    field :budget_hint, :string
    field :invoice_hint, :integer
    field :stock_hint, :integer
    field :address_hint, :boolean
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
      where: row.account_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.account_key}
  end
end
