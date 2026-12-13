defprotocol Corpus.Catalog.Ledger.Inventory.ReceiptValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Ledger.Inventory.ReceiptValidator.Export,
  for: Corpus.Catalog.Ledger.Inventory.ReceiptValidator.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Ledger.Inventory.ReceiptValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Ledger.Inventory.ReceiptValidator.Export.export(record, options)}
    end
  end
end
