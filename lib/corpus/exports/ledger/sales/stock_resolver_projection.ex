defprotocol Corpus.Ledger.Sales.StockResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Sales.StockResolver.Export, for: Corpus.Ledger.Sales.StockResolver.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Sales.StockResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Sales.StockResolver.Export.export(record, options)}
    end
  end
end
