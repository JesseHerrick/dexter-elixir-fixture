defmodule Corpus.Support.Billing.Shared.Operations.ClaimDecoder.Batch do
  alias Corpus.Support.Billing.Shared.Operations.ClaimDecoder.Schema
  alias Corpus.Pricing.Pricing.RouteAdapter.Schema, as: Peer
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

  def compare(key), do: {Schema.matching(key, 7), Peer.matching(key, 72)}
end
