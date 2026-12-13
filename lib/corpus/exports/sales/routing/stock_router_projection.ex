defprotocol Corpus.Sales.Routing.StockRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Sales.Routing.StockRouter.Export, for: Corpus.Sales.Routing.StockRouter.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Sales.Routing.StockRouter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Sales.Routing.StockRouter.Export.export(record, options)}
    end
  end
end
