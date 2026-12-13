defmodule Corpus.Catalog.Reports.Payments.Operations.Archive.Analytics.Analytics.Internal.TicketRouter.Context do
  use Corpus.Catalog.Reports.Payments.Operations.Archive.Analytics.Analytics.Internal.TicketRouter.Tagged,
    tag: :pending

  alias Corpus.Catalog.Reports.Payments.Operations.Archive.Analytics.Analytics.Internal.TicketRouter.{
    Resource,
    Schema
  }

  defdelegate lookup(key), to: Resource, as: :find_ticket_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:credit_hint, fetch_credit_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:quote_hint, fetch_quote_hint(record)}
        ],
        into: %{},
        do: {key, value}
  end

  def submit(attrs), do: dispatch_event({:ok, attrs})

  def dispatch_event(event) do
    dispatch event do
      fn input ->
        with {:ok, record} <-
               Schema.changeset(%Schema{}, input) |> Ecto.Changeset.apply_action(:insert),
             {:ok, result} <- Resource.create_record(record.ticket_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
