defprotocol Corpus.Routing.Routing.Shared.EntryAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Routing.Shared.EntryAdapter.Export,
  for: Corpus.Routing.Routing.Shared.EntryAdapter.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Routing.Shared.EntryAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Routing.Shared.EntryAdapter.Export.export(record, options)}
    end
  end
end
