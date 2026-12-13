defprotocol Corpus.Ledger.Dispatch.Operations.QuoteCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Dispatch.Operations.QuoteCache.Export,
  for: Corpus.Ledger.Dispatch.Operations.QuoteCache.Schema do
  def export(%{id: id, quote_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Dispatch.Operations.QuoteCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Dispatch.Operations.QuoteCache.Export.export(record, options)}
    end
  end
end
