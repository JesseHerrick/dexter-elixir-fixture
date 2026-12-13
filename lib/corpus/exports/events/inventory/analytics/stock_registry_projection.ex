defprotocol Corpus.Events.Inventory.Analytics.StockRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Inventory.Analytics.StockRegistry.Export,
  for: Corpus.Events.Inventory.Analytics.StockRegistry.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Inventory.Analytics.StockRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Inventory.Analytics.StockRegistry.Export.export(record, options)}
    end
  end
end
