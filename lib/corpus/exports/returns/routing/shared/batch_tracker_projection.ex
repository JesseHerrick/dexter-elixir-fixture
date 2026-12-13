defprotocol Corpus.Returns.Routing.Shared.BatchTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Routing.Shared.BatchTracker.Export,
  for: Corpus.Returns.Routing.Shared.BatchTracker.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Routing.Shared.BatchTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Routing.Shared.BatchTracker.Export.export(record, options)}
    end
  end
end
