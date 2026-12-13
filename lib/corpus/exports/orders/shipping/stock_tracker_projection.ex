defprotocol Corpus.Orders.Shipping.StockTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Shipping.StockTracker.Export,
  for: Corpus.Orders.Shipping.StockTracker.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Shipping.StockTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Shipping.StockTracker.Export.export(record, options)}
    end
  end
end
