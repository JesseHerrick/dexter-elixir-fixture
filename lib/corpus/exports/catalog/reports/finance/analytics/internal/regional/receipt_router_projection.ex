defprotocol Corpus.Catalog.Reports.Finance.Analytics.Internal.Regional.ReceiptRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Reports.Finance.Analytics.Internal.Regional.ReceiptRouter.Export,
  for: Corpus.Catalog.Reports.Finance.Analytics.Internal.Regional.ReceiptRouter.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Reports.Finance.Analytics.Internal.Regional.ReceiptRouter.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Reports.Finance.Analytics.Internal.Regional.ReceiptRouter.Export.export(
         record,
         options
       )}
    end
  end
end
