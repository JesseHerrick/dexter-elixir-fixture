defprotocol Corpus.Shipping.Reports.Regional.QuoteAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Reports.Regional.QuoteAdapter.Export,
  for: Corpus.Shipping.Reports.Regional.QuoteAdapter.Schema do
  def export(%{id: id, quote_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Reports.Regional.QuoteAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Reports.Regional.QuoteAdapter.Export.export(record, options)}
    end
  end
end
