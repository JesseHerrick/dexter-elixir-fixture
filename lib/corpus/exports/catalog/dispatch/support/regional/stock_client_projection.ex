defprotocol Corpus.Catalog.Dispatch.Support.Regional.StockClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Dispatch.Support.Regional.StockClient.Export,
  for: Corpus.Catalog.Dispatch.Support.Regional.StockClient.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Dispatch.Support.Regional.StockClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Dispatch.Support.Regional.StockClient.Export.export(record, options)}
    end
  end
end
