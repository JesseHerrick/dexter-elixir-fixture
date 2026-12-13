defprotocol Corpus.Ledger.Ledger.ReceiptTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Ledger.ReceiptTracker.Export,
  for: Corpus.Ledger.Ledger.ReceiptTracker.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Ledger.ReceiptTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Ledger.ReceiptTracker.Export.export(record, options)}
    end
  end
end
