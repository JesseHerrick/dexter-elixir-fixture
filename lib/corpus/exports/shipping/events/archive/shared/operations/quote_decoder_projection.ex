defprotocol Corpus.Shipping.Events.Archive.Shared.Operations.QuoteDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Events.Archive.Shared.Operations.QuoteDecoder.Export,
  for: Corpus.Shipping.Events.Archive.Shared.Operations.QuoteDecoder.Schema do
  def export(%{id: id, quote_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Events.Archive.Shared.Operations.QuoteDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Shipping.Events.Archive.Shared.Operations.QuoteDecoder.Export.export(
         record,
         options
       )}
    end
  end
end
