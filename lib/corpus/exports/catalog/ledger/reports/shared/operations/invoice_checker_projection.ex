defprotocol Corpus.Catalog.Ledger.Reports.Shared.Operations.InvoiceChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Ledger.Reports.Shared.Operations.InvoiceChecker.Export,
  for: Corpus.Catalog.Ledger.Reports.Shared.Operations.InvoiceChecker.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Ledger.Reports.Shared.Operations.InvoiceChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Ledger.Reports.Shared.Operations.InvoiceChecker.Export.export(
         record,
         options
       )}
    end
  end
end
