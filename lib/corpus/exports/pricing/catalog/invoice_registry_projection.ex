defprotocol Corpus.Pricing.Catalog.InvoiceRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Catalog.InvoiceRegistry.Export,
  for: Corpus.Pricing.Catalog.InvoiceRegistry.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Catalog.InvoiceRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Catalog.InvoiceRegistry.Export.export(record, options)}
    end
  end
end
