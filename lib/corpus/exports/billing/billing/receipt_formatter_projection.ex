defprotocol Corpus.Billing.Billing.ReceiptFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Billing.ReceiptFormatter.Export,
  for: Corpus.Billing.Billing.ReceiptFormatter.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Billing.ReceiptFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Billing.ReceiptFormatter.Export.export(record, options)}
    end
  end
end
