defmodule Corpus.Catalog.Routing.Ledger.BudgetClient.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogroutingledger_budget_client" do
    field :budget_key, :string
    field :priority, :integer, default: 7

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :account_hint, :integer
    field :claim_hint, :boolean
    field :invoice_hint, :integer
    field :order_hint, :string
    field :budget_hint, :boolean
    field :batch_hint, :integer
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
      where: row.budget_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.budget_key}
  end
end
