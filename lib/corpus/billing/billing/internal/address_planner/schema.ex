defmodule Corpus.Billing.Billing.Internal.AddressPlanner.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "billingbilling_address_planner" do
    field :address_key, :string
    field :priority, :integer, default: 8

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :order_hint, :integer
    field :item_hint, :string
    field :parcel_hint, :string
    field :account_hint, :string
    field :charge_hint, :boolean
    field :route_hint, :boolean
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
      where: row.address_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.address_key}
  end
end
