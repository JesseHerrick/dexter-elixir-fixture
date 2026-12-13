defprotocol Corpus.Catalog.Routing.Pricing.ReceiptFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Routing.Pricing.ReceiptFilter.Export,
  for: Corpus.Catalog.Routing.Pricing.ReceiptFilter.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Routing.Pricing.ReceiptFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Routing.Pricing.ReceiptFilter.Export.export(record, options)}
    end
  end
end
