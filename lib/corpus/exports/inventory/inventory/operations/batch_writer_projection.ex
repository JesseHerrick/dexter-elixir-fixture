defprotocol Corpus.Inventory.Inventory.Operations.BatchWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Inventory.Operations.BatchWriter.Export,
  for: Corpus.Inventory.Inventory.Operations.BatchWriter.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Inventory.Operations.BatchWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Inventory.Operations.BatchWriter.Export.export(record, options)}
    end
  end
end
