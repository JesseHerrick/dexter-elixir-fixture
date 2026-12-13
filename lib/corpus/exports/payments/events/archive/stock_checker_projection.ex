defprotocol Corpus.Payments.Events.Archive.StockChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Events.Archive.StockChecker.Export,
  for: Corpus.Payments.Events.Archive.StockChecker.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Events.Archive.StockChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Events.Archive.StockChecker.Export.export(record, options)}
    end
  end
end
