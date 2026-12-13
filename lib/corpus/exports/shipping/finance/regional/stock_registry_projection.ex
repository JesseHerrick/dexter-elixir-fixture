defprotocol Corpus.Shipping.Finance.Regional.StockRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Finance.Regional.StockRegistry.Export,
  for: Corpus.Shipping.Finance.Regional.StockRegistry.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Finance.Regional.StockRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Finance.Regional.StockRegistry.Export.export(record, options)}
    end
  end
end
