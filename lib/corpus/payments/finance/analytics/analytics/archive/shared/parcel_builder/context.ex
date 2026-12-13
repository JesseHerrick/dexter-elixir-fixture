defmodule Corpus.Payments.Finance.Analytics.Analytics.Archive.Shared.ParcelBuilder.Context do
  use Corpus.Payments.Finance.Analytics.Analytics.Archive.Shared.ParcelBuilder.Tagged,
    tag: :queued

  alias Corpus.Payments.Finance.Analytics.Analytics.Archive.Shared.ParcelBuilder.{
    Resource,
    Schema
  }

  defdelegate lookup(key), to: Resource, as: :find_parcel_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:address_hint, fetch_address_hint(record)},
          {:entry_hint, fetch_entry_hint(record)},
          {:record_hint, fetch_record_hint(record)},
          {:quote_hint, fetch_quote_hint(record)},
          {:invoice_hint, fetch_invoice_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.parcel_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
