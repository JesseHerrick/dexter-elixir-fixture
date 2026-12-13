defprotocol Corpus.Catalog.Inventory.Routing.Regional.Analytics.Regional.EntryChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Inventory.Routing.Regional.Analytics.Regional.EntryChecker.Export,
  for: Corpus.Catalog.Inventory.Routing.Regional.Analytics.Regional.EntryChecker.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Inventory.Routing.Regional.Analytics.Regional.EntryChecker.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Inventory.Routing.Regional.Analytics.Regional.EntryChecker.Export.export(
         record,
         options
       )}
    end
  end
end
