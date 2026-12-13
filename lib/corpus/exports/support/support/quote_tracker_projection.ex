defprotocol Corpus.Support.Support.QuoteTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Support.Support.QuoteTracker.Export,
  for: Corpus.Support.Support.QuoteTracker.Schema do
  def export(%{id: id, quote_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Support.Support.QuoteTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Support.Support.QuoteTracker.Export.export(record, options)}
    end
  end
end
