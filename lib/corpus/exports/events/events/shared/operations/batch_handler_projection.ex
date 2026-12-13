defprotocol Corpus.Events.Events.Shared.Operations.BatchHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Events.Shared.Operations.BatchHandler.Export,
  for: Corpus.Events.Events.Shared.Operations.BatchHandler.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Events.Shared.Operations.BatchHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Events.Shared.Operations.BatchHandler.Export.export(record, options)}
    end
  end
end
