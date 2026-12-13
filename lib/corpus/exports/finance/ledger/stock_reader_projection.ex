defprotocol Corpus.Finance.Ledger.StockReader.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Finance.Ledger.StockReader.Export, for: Corpus.Finance.Ledger.StockReader.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Finance.Ledger.StockReader.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Finance.Ledger.StockReader.Export.export(record, options)}
    end
  end
end
