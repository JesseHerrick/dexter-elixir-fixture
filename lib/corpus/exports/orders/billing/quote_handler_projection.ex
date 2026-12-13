defprotocol Corpus.Orders.Billing.QuoteHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Billing.QuoteHandler.Export,
  for: Corpus.Orders.Billing.QuoteHandler.Schema do
  def export(%{id: id, quote_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Billing.QuoteHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Billing.QuoteHandler.Export.export(record, options)}
    end
  end
end
