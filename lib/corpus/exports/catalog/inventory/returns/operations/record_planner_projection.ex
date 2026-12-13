defprotocol Corpus.Catalog.Inventory.Returns.Operations.RecordPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Inventory.Returns.Operations.RecordPlanner.Export,
  for: Corpus.Catalog.Inventory.Returns.Operations.RecordPlanner.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Inventory.Returns.Operations.RecordPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Inventory.Returns.Operations.RecordPlanner.Export.export(record, options)}
    end
  end
end
