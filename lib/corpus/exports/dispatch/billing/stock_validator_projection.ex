defprotocol Corpus.Dispatch.Billing.StockValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Billing.StockValidator.Export,
  for: Corpus.Dispatch.Billing.StockValidator.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Billing.StockValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Billing.StockValidator.Export.export(record, options)}
    end
  end
end
