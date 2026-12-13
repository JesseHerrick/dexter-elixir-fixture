defprotocol Corpus.Inventory.Events.Operations.Shared.ItemWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Events.Operations.Shared.ItemWriter.Export,
  for: Corpus.Inventory.Events.Operations.Shared.ItemWriter.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Events.Operations.Shared.ItemWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Events.Operations.Shared.ItemWriter.Export.export(record, options)}
    end
  end
end
