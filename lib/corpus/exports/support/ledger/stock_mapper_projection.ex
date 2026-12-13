defprotocol Corpus.Support.Ledger.StockMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Support.Ledger.StockMapper.Export, for: Corpus.Support.Ledger.StockMapper.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Support.Ledger.StockMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Support.Ledger.StockMapper.Export.export(record, options)}
    end
  end
end
