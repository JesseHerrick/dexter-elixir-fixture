defprotocol Corpus.Inventory.Pricing.Shared.StockClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Pricing.Shared.StockClient.Export,
  for: Corpus.Inventory.Pricing.Shared.StockClient.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Pricing.Shared.StockClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Pricing.Shared.StockClient.Export.export(record, options)}
    end
  end
end
