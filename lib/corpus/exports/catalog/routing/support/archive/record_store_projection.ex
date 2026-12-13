defprotocol Corpus.Catalog.Routing.Support.Archive.RecordStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Routing.Support.Archive.RecordStore.Export,
  for: Corpus.Catalog.Routing.Support.Archive.RecordStore.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Routing.Support.Archive.RecordStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Routing.Support.Archive.RecordStore.Export.export(record, options)}
    end
  end
end
