defprotocol Corpus.Events.Pricing.Shared.Operations.Analytics.Shared.InvoiceCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Pricing.Shared.Operations.Analytics.Shared.InvoiceCache.Export,
  for: Corpus.Events.Pricing.Shared.Operations.Analytics.Shared.InvoiceCache.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Pricing.Shared.Operations.Analytics.Shared.InvoiceCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Events.Pricing.Shared.Operations.Analytics.Shared.InvoiceCache.Export.export(
         record,
         options
       )}
    end
  end
end
