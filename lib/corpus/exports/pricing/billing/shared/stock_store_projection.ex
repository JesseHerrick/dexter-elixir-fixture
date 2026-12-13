defprotocol Corpus.Pricing.Billing.Shared.StockStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Billing.Shared.StockStore.Export,
  for: Corpus.Pricing.Billing.Shared.StockStore.Schema do
  def export(%{id: id, stock_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Billing.Shared.StockStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Billing.Shared.StockStore.Export.export(record, options)}
    end
  end
end
