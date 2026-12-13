defprotocol Corpus.Events.Payments.Analytics.StockPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Payments.Analytics.StockPlanner.Export,
  for: Corpus.Events.Payments.Analytics.StockPlanner.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Payments.Analytics.StockPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Payments.Analytics.StockPlanner.Export.export(record, options)}
    end
  end
end
