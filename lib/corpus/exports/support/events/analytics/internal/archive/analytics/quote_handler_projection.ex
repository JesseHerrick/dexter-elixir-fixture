defprotocol Corpus.Support.Events.Analytics.Internal.Archive.Analytics.QuoteHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Support.Events.Analytics.Internal.Archive.Analytics.QuoteHandler.Export,
  for: Corpus.Support.Events.Analytics.Internal.Archive.Analytics.QuoteHandler.Schema do
  def export(%{id: id, quote_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Support.Events.Analytics.Internal.Archive.Analytics.QuoteHandler.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Support.Events.Analytics.Internal.Archive.Analytics.QuoteHandler.Export.export(
         record,
         options
       )}
    end
  end
end
