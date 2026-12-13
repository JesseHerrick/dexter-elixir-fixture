defprotocol Corpus.Orders.Sales.Analytics.QuoteCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Sales.Analytics.QuoteCache.Export,
  for: Corpus.Orders.Sales.Analytics.QuoteCache.Schema do
  def export(%{id: id, quote_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Sales.Analytics.QuoteCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Sales.Analytics.QuoteCache.Export.export(record, options)}
    end
  end
end
