defprotocol Corpus.Returns.Sales.Regional.Internal.StockResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Sales.Regional.Internal.StockResolver.Export,
  for: Corpus.Returns.Sales.Regional.Internal.StockResolver.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Sales.Regional.Internal.StockResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Sales.Regional.Internal.StockResolver.Export.export(record, options)}
    end
  end
end
