defprotocol Corpus.Catalog.Catalog.Sales.Regional.Shared.Regional.StockFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Catalog.Sales.Regional.Shared.Regional.StockFilter.Export,
  for: Corpus.Catalog.Catalog.Sales.Regional.Shared.Regional.StockFilter.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Catalog.Sales.Regional.Shared.Regional.StockFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Catalog.Sales.Regional.Shared.Regional.StockFilter.Export.export(
         record,
         options
       )}
    end
  end
end
