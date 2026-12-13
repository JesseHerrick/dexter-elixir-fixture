defprotocol Corpus.Catalog.Pricing.Sales.Analytics.Regional.CreditDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Pricing.Sales.Analytics.Regional.CreditDecoder.Export,
  for: Corpus.Catalog.Pricing.Sales.Analytics.Regional.CreditDecoder.Schema do
  def export(%{id: id, credit_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Pricing.Sales.Analytics.Regional.CreditDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Pricing.Sales.Analytics.Regional.CreditDecoder.Export.export(
         record,
         options
       )}
    end
  end
end
