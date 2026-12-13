defprotocol Corpus.Catalog.Dispatch.Events.Analytics.QuoteResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Dispatch.Events.Analytics.QuoteResolver.Export,
  for: Corpus.Catalog.Dispatch.Events.Analytics.QuoteResolver.Schema do
  def export(%{id: id, quote_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Dispatch.Events.Analytics.QuoteResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Dispatch.Events.Analytics.QuoteResolver.Export.export(record, options)}
    end
  end
end
