defprotocol Corpus.Ledger.Returns.StockHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Returns.StockHandler.Export,
  for: Corpus.Ledger.Returns.StockHandler.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Returns.StockHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Returns.StockHandler.Export.export(record, options)}
    end
  end
end
