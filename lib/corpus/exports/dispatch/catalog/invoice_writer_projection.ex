defprotocol Corpus.Dispatch.Catalog.InvoiceWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Catalog.InvoiceWriter.Export,
  for: Corpus.Dispatch.Catalog.InvoiceWriter.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Catalog.InvoiceWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Catalog.InvoiceWriter.Export.export(record, options)}
    end
  end
end
