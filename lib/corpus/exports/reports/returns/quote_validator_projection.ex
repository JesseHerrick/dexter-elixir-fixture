defprotocol Corpus.Reports.Returns.QuoteValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Returns.QuoteValidator.Export,
  for: Corpus.Reports.Returns.QuoteValidator.Schema do
  def export(%{id: id, quote_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Returns.QuoteValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Returns.QuoteValidator.Export.export(record, options)}
    end
  end
end
