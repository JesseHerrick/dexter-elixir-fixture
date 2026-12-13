defprotocol Corpus.Ledger.Inventory.Operations.ReceiptFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Inventory.Operations.ReceiptFormatter.Export,
  for: Corpus.Ledger.Inventory.Operations.ReceiptFormatter.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Inventory.Operations.ReceiptFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Inventory.Operations.ReceiptFormatter.Export.export(record, options)}
    end
  end
end
