defprotocol Corpus.Catalog.Events.RecordResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Events.RecordResolver.Export,
  for: Corpus.Catalog.Events.RecordResolver.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Events.RecordResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Events.RecordResolver.Export.export(record, options)}
    end
  end
end
