defmodule Corpus.Payments.Ledger.AddressReader.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "paymentsledger_address_reader" do
    field :address_key, :string
    field :priority, :integer, default: 16
    field :labels, {:array, :string}, default: []
    field :quote_hint, :string
    field :claim_hint, :boolean
    field :ticket_hint, :string
    field :batch_hint, :string
    field :credit_hint, :boolean
    field :budget_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:address_key, :priority])
    |> validate_required([:address_key])
    |> Ecto.Changeset.validate_number(:priority, greater_than_or_equal_to: 0)

  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.address_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.address_key}
  end
end
