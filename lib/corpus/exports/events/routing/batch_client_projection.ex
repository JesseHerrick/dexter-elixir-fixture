defprotocol Corpus.Events.Routing.BatchClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Routing.BatchClient.Export, for: Corpus.Events.Routing.BatchClient.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Routing.BatchClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Routing.BatchClient.Export.export(record, options)}
    end
  end
end
