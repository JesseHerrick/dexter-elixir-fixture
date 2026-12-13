defprotocol Corpus.Reports.Returns.Regional.Operations.StockDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Returns.Regional.Operations.StockDecoder.Export,
  for: Corpus.Reports.Returns.Regional.Operations.StockDecoder.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Returns.Regional.Operations.StockDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Returns.Regional.Operations.StockDecoder.Export.export(record, options)}
    end
  end
end
