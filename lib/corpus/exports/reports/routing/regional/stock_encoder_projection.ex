defprotocol Corpus.Reports.Routing.Regional.StockEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Routing.Regional.StockEncoder.Export,
  for: Corpus.Reports.Routing.Regional.StockEncoder.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Routing.Regional.StockEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Routing.Regional.StockEncoder.Export.export(record, options)}
    end
  end
end
