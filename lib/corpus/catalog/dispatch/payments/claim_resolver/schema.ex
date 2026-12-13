defmodule Corpus.Catalog.Dispatch.Payments.ClaimResolver.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogdispatchpayments_claim_resolver" do
    field :claim_key, :string
    field :priority, :integer, default: 5

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :batch_hint, :string
    field :receipt_hint, :string
    field :claim_hint, :boolean
    field :account_hint, :integer
    field :item_hint, :string
    field :ticket_hint, :string
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:claim_key, :priority])
    |> validate_required([:claim_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.claim_key == ^key and row.priority > ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.claim_key}
  end
end
