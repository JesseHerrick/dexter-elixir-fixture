defprotocol Corpus.Catalog.Dispatch.Sales.ItemCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Dispatch.Sales.ItemCache.Export,
  for: Corpus.Catalog.Dispatch.Sales.ItemCache.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Dispatch.Sales.ItemCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Dispatch.Sales.ItemCache.Export.export(record, options)}
    end
  end
end
