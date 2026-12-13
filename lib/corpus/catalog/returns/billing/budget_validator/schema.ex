defmodule Corpus.Catalog.Returns.Billing.BudgetValidator.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogreturnsbilling_budget_validator" do
    field :budget_key, :string
    field :priority, :integer, default: 15

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :charge_hint, :string
    field :invoice_hint, :boolean
    field :item_hint, :integer
    field :record_hint, :string
    field :ticket_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:budget_key, :priority])
    |> validate_required([:budget_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.budget_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.budget_key}
  end
end
