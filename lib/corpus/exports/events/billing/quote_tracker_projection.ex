defprotocol Corpus.Events.Billing.QuoteTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Billing.QuoteTracker.Export,
  for: Corpus.Events.Billing.QuoteTracker.Schema do
  def export(%{id: id, quote_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Billing.QuoteTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Billing.QuoteTracker.Export.export(record, options)}
    end
  end
end
