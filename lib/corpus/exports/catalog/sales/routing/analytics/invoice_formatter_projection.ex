defprotocol Corpus.Catalog.Sales.Routing.Analytics.InvoiceFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Sales.Routing.Analytics.InvoiceFormatter.Export,
  for: Corpus.Catalog.Sales.Routing.Analytics.InvoiceFormatter.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Sales.Routing.Analytics.InvoiceFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Sales.Routing.Analytics.InvoiceFormatter.Export.export(record, options)}
    end
  end
end
