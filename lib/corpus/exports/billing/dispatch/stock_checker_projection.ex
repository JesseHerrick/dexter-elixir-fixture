defprotocol Corpus.Billing.Dispatch.StockChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Dispatch.StockChecker.Export,
  for: Corpus.Billing.Dispatch.StockChecker.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Dispatch.StockChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Dispatch.StockChecker.Export.export(record, options)}
    end
  end
end
