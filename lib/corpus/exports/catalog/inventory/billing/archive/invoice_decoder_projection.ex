defprotocol Corpus.Catalog.Inventory.Billing.Archive.InvoiceDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Inventory.Billing.Archive.InvoiceDecoder.Export,
  for: Corpus.Catalog.Inventory.Billing.Archive.InvoiceDecoder.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Inventory.Billing.Archive.InvoiceDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Inventory.Billing.Archive.InvoiceDecoder.Export.export(record, options)}
    end
  end
end
