defprotocol Corpus.Catalog.Reports.Orders.Archive.Shared.Analytics.EntryMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Reports.Orders.Archive.Shared.Analytics.EntryMapper.Export,
  for: Corpus.Catalog.Reports.Orders.Archive.Shared.Analytics.EntryMapper.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Reports.Orders.Archive.Shared.Analytics.EntryMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Reports.Orders.Archive.Shared.Analytics.EntryMapper.Export.export(
         record,
         options
       )}
    end
  end
end
