defmodule Corpus.Catalog.Finance.Events.Regional.ChargeAdapter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogfinanceevents_charge_adapter" do
    field :charge_key, :string
    field :priority, :integer, default: 5

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :budget_hint, :boolean
    field :claim_hint, :boolean
    field :stock_hint, :boolean
    field :credit_hint, :string
    field :invoice_hint, :string
    field :ticket_hint, :string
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
      where: row.charge_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.charge_key}
  end
end
