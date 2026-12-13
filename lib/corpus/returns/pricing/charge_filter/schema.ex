defmodule Corpus.Returns.Pricing.ChargeFilter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "returnspricing_charge_filter" do
    field :charge_key, :string
    field :priority, :integer, default: 0

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :receipt_hint, :integer
    field :address_hint, :integer
    field :credit_hint, :string
    field :order_hint, :string
    field :batch_hint, :string
    field :charge_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:charge_key, :priority])
    |> validate_required([:charge_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.charge_key == ^key and row.priority > ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.charge_key}
  end
end
