defprotocol Corpus.Events.Dispatch.Operations.Regional.BatchMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Dispatch.Operations.Regional.BatchMapper.Export,
  for: Corpus.Events.Dispatch.Operations.Regional.BatchMapper.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Dispatch.Operations.Regional.BatchMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Dispatch.Operations.Regional.BatchMapper.Export.export(record, options)}
    end
  end
end
