defprotocol Corpus.Payments.Billing.Analytics.Shared.ReceiptEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Billing.Analytics.Shared.ReceiptEncoder.Export,
  for: Corpus.Payments.Billing.Analytics.Shared.ReceiptEncoder.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Billing.Analytics.Shared.ReceiptEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Billing.Analytics.Shared.ReceiptEncoder.Export.export(record, options)}
    end
  end
end
