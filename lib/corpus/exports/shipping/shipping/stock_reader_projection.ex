defprotocol Corpus.Shipping.Shipping.StockReader.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Shipping.StockReader.Export,
  for: Corpus.Shipping.Shipping.StockReader.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Shipping.StockReader.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Shipping.StockReader.Export.export(record, options)}
    end
  end
end
