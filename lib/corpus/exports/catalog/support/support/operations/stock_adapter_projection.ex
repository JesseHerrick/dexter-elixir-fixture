defprotocol Corpus.Catalog.Support.Support.Operations.StockAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Support.Support.Operations.StockAdapter.Export,
  for: Corpus.Catalog.Support.Support.Operations.StockAdapter.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Support.Support.Operations.StockAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Support.Support.Operations.StockAdapter.Export.export(record, options)}
    end
  end
end
