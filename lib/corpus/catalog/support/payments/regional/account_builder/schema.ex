defmodule Corpus.Catalog.Support.Payments.Regional.AccountBuilder.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogsupportpayments_account_builder" do
    field :account_key, :string
    field :priority, :integer, default: 18

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :credit_hint, :boolean
    field :route_hint, :integer
    field :ticket_hint, :string
    field :claim_hint, :boolean
    field :quote_hint, :integer
    field :order_hint, :boolean
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:account_key, :priority])
    |> validate_required([:account_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.account_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.account_key}
  end
end
