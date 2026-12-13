defprotocol Corpus.Catalog.Reports.Inventory.Regional.InvoiceStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Reports.Inventory.Regional.InvoiceStore.Export,
  for: Corpus.Catalog.Reports.Inventory.Regional.InvoiceStore.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Reports.Inventory.Regional.InvoiceStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Reports.Inventory.Regional.InvoiceStore.Export.export(record, options)}
    end
  end
end
