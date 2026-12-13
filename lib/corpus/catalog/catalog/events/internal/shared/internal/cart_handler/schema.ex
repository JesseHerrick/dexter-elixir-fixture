defmodule Corpus.Catalog.Catalog.Events.Internal.Shared.Internal.CartHandler.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogcatalogevents_cart_handler" do
    field :cart_key, :string
    field :priority, :integer, default: 9

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :quote_hint, :integer
    field :stock_hint, :integer
    field :item_hint, :boolean
    field :account_hint, :string
    field :charge_hint, :boolean
    field :invoice_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:cart_key, :priority])
    |> validate_required([:cart_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.cart_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.cart_key}
  end
end
