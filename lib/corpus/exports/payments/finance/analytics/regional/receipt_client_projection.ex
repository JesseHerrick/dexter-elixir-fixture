defprotocol Corpus.Payments.Finance.Analytics.Regional.ReceiptClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Finance.Analytics.Regional.ReceiptClient.Export,
  for: Corpus.Payments.Finance.Analytics.Regional.ReceiptClient.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Finance.Analytics.Regional.ReceiptClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Payments.Finance.Analytics.Regional.ReceiptClient.Export.export(record, options)}
    end
  end
end
