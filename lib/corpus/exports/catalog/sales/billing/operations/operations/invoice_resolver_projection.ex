defprotocol Corpus.Catalog.Sales.Billing.Operations.Operations.InvoiceResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Sales.Billing.Operations.Operations.InvoiceResolver.Export,
  for: Corpus.Catalog.Sales.Billing.Operations.Operations.InvoiceResolver.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Sales.Billing.Operations.Operations.InvoiceResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Sales.Billing.Operations.Operations.InvoiceResolver.Export.export(
         record,
         options
       )}
    end
  end
end
