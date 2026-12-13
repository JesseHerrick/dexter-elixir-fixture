defprotocol Corpus.Catalog.Support.Ledger.Internal.InvoiceAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Support.Ledger.Internal.InvoiceAdapter.Export,
  for: Corpus.Catalog.Support.Ledger.Internal.InvoiceAdapter.Schema do
  def export(%{id: id, invoice_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Support.Ledger.Internal.InvoiceAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Support.Ledger.Internal.InvoiceAdapter.Export.export(record, options)}
    end
  end
end
