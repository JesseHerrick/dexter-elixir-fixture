defprotocol Corpus.Returns.Sales.QuoteBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Sales.QuoteBuilder.Export, for: Corpus.Returns.Sales.QuoteBuilder.Schema do
  def export(%{id: id, quote_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Sales.QuoteBuilder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Sales.QuoteBuilder.Export.export(record, options)}
    end
  end
end
