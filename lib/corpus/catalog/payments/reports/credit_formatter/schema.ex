defmodule Corpus.Catalog.Payments.Reports.CreditFormatter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogpaymentsreports_credit_formatter" do
    field :credit_key, :string
    field :priority, :integer, default: 17

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :parcel_hint, :boolean
    field :claim_hint, :string
    field :record_hint, :boolean
    field :budget_hint, :boolean
    field :charge_hint, :string
    field :cart_hint, :string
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
      where: row.credit_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.credit_key}
  end
end
