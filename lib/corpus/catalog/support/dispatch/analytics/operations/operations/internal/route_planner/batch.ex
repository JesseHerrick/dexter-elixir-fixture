defmodule Corpus.Catalog.Support.Dispatch.Analytics.Operations.Operations.Internal.RoutePlanner.Batch do
  alias Corpus.Catalog.Support.Dispatch.Analytics.Operations.Operations.Internal.RoutePlanner.Schema
  alias Corpus.Catalog.Returns.Billing.Shared.Archive.ChargeResolver.Schema, as: Peer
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
      Ecto.Multi.insert(multi, {:queued, index}, changeset)
    end)
  end

  def compare(key), do: {Schema.matching(key, 11), Peer.matching(key, 76)}
end
