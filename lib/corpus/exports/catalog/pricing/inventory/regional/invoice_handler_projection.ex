defprotocol Corpus.Catalog.Pricing.Inventory.Regional.InvoiceHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Pricing.Inventory.Regional.InvoiceHandler.Export,
  for: Corpus.Catalog.Pricing.Inventory.Regional.InvoiceHandler.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Pricing.Inventory.Regional.InvoiceHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Pricing.Inventory.Regional.InvoiceHandler.Export.export(record, options)}
    end
  end
end
