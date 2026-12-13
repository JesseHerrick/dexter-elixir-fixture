defprotocol Corpus.Finance.Catalog.Archive.InvoiceClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Finance.Catalog.Archive.InvoiceClient.Export,
  for: Corpus.Finance.Catalog.Archive.InvoiceClient.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Finance.Catalog.Archive.InvoiceClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Finance.Catalog.Archive.InvoiceClient.Export.export(record, options)}
    end
  end
end
