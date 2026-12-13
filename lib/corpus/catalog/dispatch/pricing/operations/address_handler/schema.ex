defmodule Corpus.Catalog.Dispatch.Pricing.Operations.AddressHandler.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogdispatchpricing_address_handler" do
    field :address_key, :string
    field :priority, :integer, default: 15

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :parcel_hint, :string
    field :batch_hint, :string
    field :credit_hint, :integer
    field :receipt_hint, :integer
    field :invoice_hint, :boolean
    field :item_hint, :string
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
      order_by: [asc: row.priority],
      select: {row.id, row.address_key}
  end
end
