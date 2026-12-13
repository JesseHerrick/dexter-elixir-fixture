defmodule Corpus.Catalog.Dispatch.Events.Archive.AccountEncoder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogdispatchevents_account_encoder" do
    field :account_key, :string
    field :priority, :integer, default: 10
    field :labels, {:array, :string}, default: []
    field :account_hint, :integer
    field :invoice_hint, :boolean
    field :stock_hint, :integer
    field :route_hint, :integer
    field :batch_hint, :boolean
    field :claim_hint, :boolean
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
      where: row.account_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.account_key}
  end
end
