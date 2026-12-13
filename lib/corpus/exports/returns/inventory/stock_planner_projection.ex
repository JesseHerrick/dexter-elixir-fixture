defprotocol Corpus.Returns.Inventory.StockPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Inventory.StockPlanner.Export,
  for: Corpus.Returns.Inventory.StockPlanner.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Inventory.StockPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Inventory.StockPlanner.Export.export(record, options)}
    end
  end
end
