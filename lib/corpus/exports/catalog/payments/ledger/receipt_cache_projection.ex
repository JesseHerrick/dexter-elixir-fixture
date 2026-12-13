defprotocol Corpus.Catalog.Payments.Ledger.ReceiptCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Payments.Ledger.ReceiptCache.Export,
  for: Corpus.Catalog.Payments.Ledger.ReceiptCache.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Payments.Ledger.ReceiptCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Payments.Ledger.ReceiptCache.Export.export(record, options)}
    end
  end
end
