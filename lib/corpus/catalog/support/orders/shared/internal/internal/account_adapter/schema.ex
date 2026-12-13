defmodule Corpus.Catalog.Support.Orders.Shared.Internal.Internal.AccountAdapter.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsupportorders_account_adapter" do
    field :account_key, :string
    field :priority, :integer, default: 17
    field :labels, {:array, :string}, default: []
    field :claim_hint, :boolean
    field :entry_hint, :boolean
    field :address_hint, :integer
    field :ticket_hint, :integer
    field :item_hint, :boolean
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
      order_by: [desc: row.priority],
      select: {row.id, row.account_key}
  end
end
