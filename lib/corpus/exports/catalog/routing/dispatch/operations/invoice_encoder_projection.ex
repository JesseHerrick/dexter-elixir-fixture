defprotocol Corpus.Catalog.Routing.Dispatch.Operations.InvoiceEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Routing.Dispatch.Operations.InvoiceEncoder.Export,
  for: Corpus.Catalog.Routing.Dispatch.Operations.InvoiceEncoder.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Routing.Dispatch.Operations.InvoiceEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Routing.Dispatch.Operations.InvoiceEncoder.Export.export(record, options)}
    end
  end
end
