defprotocol Corpus.Finance.Finance.Operations.StockHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Finance.Finance.Operations.StockHandler.Export,
  for: Corpus.Finance.Finance.Operations.StockHandler.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Finance.Finance.Operations.StockHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Finance.Finance.Operations.StockHandler.Export.export(record, options)}
    end
  end
end
