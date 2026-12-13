defprotocol Corpus.Orders.Inventory.StockValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Inventory.StockValidator.Export,
  for: Corpus.Orders.Inventory.StockValidator.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Inventory.StockValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Inventory.StockValidator.Export.export(record, options)}
    end
  end
end
