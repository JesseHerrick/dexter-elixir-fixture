defprotocol Corpus.Returns.Routing.RecordReader.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Routing.RecordReader.Export,
  for: Corpus.Returns.Routing.RecordReader.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Routing.RecordReader.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Routing.RecordReader.Export.export(record, options)}
    end
  end
end
