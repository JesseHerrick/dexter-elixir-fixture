defprotocol Corpus.Catalog.Billing.Shipping.Analytics.Archive.ReceiptResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Billing.Shipping.Analytics.Archive.ReceiptResolver.Export,
  for: Corpus.Catalog.Billing.Shipping.Analytics.Archive.ReceiptResolver.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Billing.Shipping.Analytics.Archive.ReceiptResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Billing.Shipping.Analytics.Archive.ReceiptResolver.Export.export(
         record,
         options
       )}
    end
  end
end
