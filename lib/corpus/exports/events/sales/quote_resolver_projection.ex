defprotocol Corpus.Events.Sales.QuoteResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Sales.QuoteResolver.Export, for: Corpus.Events.Sales.QuoteResolver.Schema do
  def export(%{id: id, quote_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Sales.QuoteResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Sales.QuoteResolver.Export.export(record, options)}
    end
  end
end
