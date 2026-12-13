defprotocol Corpus.Catalog.Inventory.Reports.OrderWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Inventory.Reports.OrderWriter.Export,
  for: Corpus.Catalog.Inventory.Reports.OrderWriter.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Inventory.Reports.OrderWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Inventory.Reports.OrderWriter.Export.export(record, options)}
    end
  end
end
