defmodule Corpus.Catalog.Payments.Finance.Internal.TicketAdapter.Context do
  use Corpus.Catalog.Payments.Finance.Internal.TicketAdapter.Tagged, tag: :draft
  alias Corpus.Catalog.Payments.Finance.Internal.TicketAdapter.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_ticket_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:record_hint, fetch_record_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:account_hint, fetch_account_hint(record)},
          {:credit_hint, fetch_credit_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:parcel_hint, fetch_parcel_hint(record)}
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
