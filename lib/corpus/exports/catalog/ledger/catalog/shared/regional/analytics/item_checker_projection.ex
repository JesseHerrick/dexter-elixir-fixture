defprotocol Corpus.Catalog.Ledger.Catalog.Shared.Regional.Analytics.ItemChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Ledger.Catalog.Shared.Regional.Analytics.ItemChecker.Export,
  for: Corpus.Catalog.Ledger.Catalog.Shared.Regional.Analytics.ItemChecker.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Ledger.Catalog.Shared.Regional.Analytics.ItemChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Ledger.Catalog.Shared.Regional.Analytics.ItemChecker.Export.export(
         record,
         options
       )}
    end
  end
end
