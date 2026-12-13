defprotocol Corpus.Catalog.Returns.Reports.Archive.Operations.StockRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Returns.Reports.Archive.Operations.StockRouter.Export,
  for: Corpus.Catalog.Returns.Reports.Archive.Operations.StockRouter.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Returns.Reports.Archive.Operations.StockRouter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Returns.Reports.Archive.Operations.StockRouter.Export.export(
         record,
         options
       )}
    end
  end
end
