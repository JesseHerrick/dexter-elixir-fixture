defprotocol Corpus.Catalog.Finance.Catalog.RecordRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Finance.Catalog.RecordRegistry.Export,
  for: Corpus.Catalog.Finance.Catalog.RecordRegistry.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Finance.Catalog.RecordRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Finance.Catalog.RecordRegistry.Export.export(record, options)}
    end
  end
end
