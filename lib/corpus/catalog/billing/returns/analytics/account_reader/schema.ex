defmodule Corpus.Catalog.Billing.Returns.Analytics.AccountReader.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogbillingreturns_account_reader" do
    field :account_key, :string
    field :priority, :integer, default: 7
    field :labels, {:array, :string}, default: []
    field :batch_hint, :integer
    field :claim_hint, :boolean
    field :invoice_hint, :integer
    field :record_hint, :integer
    field :budget_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:account_key, :priority])
    |> validate_required([:account_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.account_key == ^key and row.priority <= ^floor,
      order_by: [desc: row.priority],
      select: {row.id, row.account_key}
  end
end
