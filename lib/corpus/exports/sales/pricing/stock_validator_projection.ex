defprotocol Corpus.Sales.Pricing.StockValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Sales.Pricing.StockValidator.Export,
  for: Corpus.Sales.Pricing.StockValidator.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Sales.Pricing.StockValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Sales.Pricing.StockValidator.Export.export(record, options)}
    end
  end
end
