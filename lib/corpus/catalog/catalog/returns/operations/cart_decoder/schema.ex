defmodule Corpus.Catalog.Catalog.Returns.Operations.CartDecoder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogcatalogreturns_cart_decoder" do
    field :cart_key, :string
    field :priority, :integer, default: 12

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :credit_hint, :boolean
    field :order_hint, :integer
    field :address_hint, :boolean
    field :charge_hint, :boolean
    field :parcel_hint, :integer
    field :batch_hint, :string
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
      order_by: [desc: row.priority],
      select: {row.id, row.cart_key}
  end
end
