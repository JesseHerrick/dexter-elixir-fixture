defmodule Corpus.Catalog.Reports.Payments.Regional.Archive.QuoteChecker.Schema do
  use Ecto.Schema
  import Ecto.Changeset, only: [cast: 3, validate_required: 2]
  import Ecto.Query, only: [from: 2]

  schema "catalogreportspayments_quote_checker" do
    field :quote_key, :string
    field :priority, :integer, default: 12

    embeds_one :audit, Audit, primary_key: false do
      field :source, :string
      field :revision, :integer
    end

    field :record_hint, :string
    field :account_hint, :string
    field :stock_hint, :integer
    field :receipt_hint, :string
    field :cart_hint, :integer
    field :ticket_hint, :integer
    timestamps()
  end

  def changeset(record, attrs) do
    record
    |> cast(attrs, [:quote_key, :priority])
    |> validate_required([:quote_key])
    |> Ecto.Changeset.cast_embed(:audit,
      with: fn audit, values -> cast(audit, values, [:source, :revision]) end
    )
  end

  def matching(key, floor) do
    from row in __MODULE__,
      where: row.quote_key == ^key and row.priority <= ^floor,
      order_by: [asc: row.priority],
      select: {row.id, row.quote_key}
  end
end
