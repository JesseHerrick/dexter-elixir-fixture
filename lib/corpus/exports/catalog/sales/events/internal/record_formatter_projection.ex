defprotocol Corpus.Catalog.Sales.Events.Internal.RecordFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Sales.Events.Internal.RecordFormatter.Export,
  for: Corpus.Catalog.Sales.Events.Internal.RecordFormatter.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Sales.Events.Internal.RecordFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Sales.Events.Internal.RecordFormatter.Export.export(record, options)}
    end
  end
end
