defprotocol Corpus.Catalog.Pricing.Routing.QuoteClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Pricing.Routing.QuoteClient.Export,
  for: Corpus.Catalog.Pricing.Routing.QuoteClient.Schema do
  def export(%{id: id, quote_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Pricing.Routing.QuoteClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Pricing.Routing.QuoteClient.Export.export(record, options)}
    end
  end
end
