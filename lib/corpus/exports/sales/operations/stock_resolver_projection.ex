defprotocol Corpus.Sales.Operations.StockResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Sales.Operations.StockResolver.Export,
  for: Corpus.Sales.Operations.StockResolver.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Sales.Operations.StockResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Sales.Operations.StockResolver.Export.export(record, options)}
    end
  end
end
