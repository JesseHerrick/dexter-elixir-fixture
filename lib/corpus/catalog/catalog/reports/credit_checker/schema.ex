defmodule Corpus.Catalog.Catalog.Reports.CreditChecker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogcatalogreports_credit_checker" do
    field :credit_key, :string
    field :priority, :integer, default: 4
    field :labels, {:array, :string}, default: []
    field :address_hint, :integer
    field :quote_hint, :integer
    field :receipt_hint, :integer
    field :budget_hint, :string
    field :account_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:credit_key, :priority])
    |> validate_required([:credit_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.credit_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.credit_key}
  end
end
