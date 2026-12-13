defprotocol Corpus.Routing.Inventory.StockMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Inventory.StockMapper.Export,
  for: Corpus.Routing.Inventory.StockMapper.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Inventory.StockMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Inventory.StockMapper.Export.export(record, options)}
    end
  end
end
