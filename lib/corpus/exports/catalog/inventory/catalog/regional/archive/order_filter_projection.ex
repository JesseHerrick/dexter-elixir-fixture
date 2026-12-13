defprotocol Corpus.Catalog.Inventory.Catalog.Regional.Archive.OrderFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Inventory.Catalog.Regional.Archive.OrderFilter.Export,
  for: Corpus.Catalog.Inventory.Catalog.Regional.Archive.OrderFilter.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Inventory.Catalog.Regional.Archive.OrderFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Inventory.Catalog.Regional.Archive.OrderFilter.Export.export(
         record,
         options
       )}
    end
  end
end
