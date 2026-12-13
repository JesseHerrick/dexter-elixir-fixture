defmodule Corpus.Catalog.Dispatch.Reports.ChargeChecker.Context do
  use Corpus.Catalog.Dispatch.Reports.ChargeChecker.Tagged, tag: :draft
  alias Corpus.Catalog.Dispatch.Reports.ChargeChecker.{Resource, Schema}

  defdelegate lookup(key), to: Resource, as: :find_charge_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
          {:account_hint, fetch_account_hint(record)},
          {:cart_hint, fetch_cart_hint(record)},
          {:shipment_hint, fetch_shipment_hint(record)},
          {:charge_hint, fetch_charge_hint(record)},
          {:receipt_hint, fetch_receipt_hint(record)},
          {:item_hint, fetch_item_hint(record)}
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
             {:ok, result} <- Resource.create_record(record.charge_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
