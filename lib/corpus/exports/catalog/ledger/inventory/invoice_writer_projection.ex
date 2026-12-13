defprotocol Corpus.Catalog.Ledger.Inventory.InvoiceWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Ledger.Inventory.InvoiceWriter.Export,
  for: Corpus.Catalog.Ledger.Inventory.InvoiceWriter.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Ledger.Inventory.InvoiceWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Ledger.Inventory.InvoiceWriter.Export.export(record, options)}
    end
  end
end
