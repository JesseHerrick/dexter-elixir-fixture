defprotocol Corpus.Pricing.Orders.Archive.Shared.Internal.StockClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Orders.Archive.Shared.Internal.StockClient.Export,
  for: Corpus.Pricing.Orders.Archive.Shared.Internal.StockClient.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Orders.Archive.Shared.Internal.StockClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Pricing.Orders.Archive.Shared.Internal.StockClient.Export.export(record, options)}
    end
  end
end
