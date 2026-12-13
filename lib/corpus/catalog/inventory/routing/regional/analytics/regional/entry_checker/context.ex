defmodule Corpus.Catalog.Inventory.Routing.Regional.Analytics.Regional.EntryChecker.Context do
  use Corpus.Catalog.Inventory.Routing.Regional.Analytics.Regional.EntryChecker.Tagged,
    tag: :draft

  alias Corpus.Catalog.Inventory.Routing.Regional.Analytics.Regional.EntryChecker.{
    Resource,
    Schema
  }

  defdelegate lookup(key), to: Resource, as: :find_entry_key
  defdelegate search(key, floor), to: Schema, as: :matching

  def tagged({:ok, value}), do: super(value)
  def tagged(value), do: super(value)

  def hints(record) do
    for {key, {:ok, value}} <- [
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
             {:ok, result} <- Resource.create_record(record.entry_key) do
          {:ok, tagged(result)}
        end
      end
    end
  end
end
