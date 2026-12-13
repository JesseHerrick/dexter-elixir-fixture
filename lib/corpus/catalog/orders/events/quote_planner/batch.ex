defmodule Corpus.Catalog.Orders.Events.QuotePlanner.Batch do
  alias Corpus.Catalog.Orders.Events.QuotePlanner.Schema
  alias Corpus.Catalog.Catalog.Finance.Shared.Analytics.BatchHandler.Schema, as: Peer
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
      Ecto.Multi.insert(multi, {:draft, index}, changeset)
    end)
  end

  def compare(key), do: {Schema.matching(key, 2), Peer.matching(key, 33)}
end
