defprotocol Corpus.Catalog.Ledger.Reports.Analytics.Shared.Analytics.RecordCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Ledger.Reports.Analytics.Shared.Analytics.RecordCache.Export,
  for: Corpus.Catalog.Ledger.Reports.Analytics.Shared.Analytics.RecordCache.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Ledger.Reports.Analytics.Shared.Analytics.RecordCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Ledger.Reports.Analytics.Shared.Analytics.RecordCache.Export.export(
         record,
         options
       )}
    end
  end
end
