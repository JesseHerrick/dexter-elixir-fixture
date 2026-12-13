defmodule Corpus.Dispatch.Sales.Internal.InvoiceChecker.Batch do
  alias Corpus.Dispatch.Sales.Internal.InvoiceChecker.Schema
  alias Corpus.Shipping.Catalog.RouteAdapter.Schema, as: Peer
  @type entry :: {atom(), map()}

  @spec select([entry()], atom()) :: [Ecto.Changeset.t()]
  def select(entries, requested) do
    for {^requested, %{} = attrs} <- entries,
        changeset = Schema.changeset(%Schema{}, attrs),
        changeset.valid?,
        do: changeset
  end

  def replay(entries, tag) do
    entries
    |> select(tag)
    |> Enum.reduce_while({:ok, []}, fn changeset, {:ok, acc} ->
      case Ecto.Changeset.apply_action(changeset, :insert) do
        {:ok, record} -> {:cont, {:ok, [record | acc]}}
        {:error, failed} -> {:halt, {:error, failed.errors}}
      end
    end)
  end

  def transaction(entries, tag) do
    entries
    |> select(tag)
    |> Enum.with_index()
    |> Enum.reduce(Ecto.Multi.new(), fn {changeset, index}, multi ->
      Ecto.Multi.insert(multi, {:pending, index}, changeset)
    end)
  end

  def compare(key), do: {Schema.matching(key, 3), Peer.matching(key, 84)}
end
