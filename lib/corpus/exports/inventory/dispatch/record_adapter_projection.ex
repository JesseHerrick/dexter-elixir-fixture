defprotocol Corpus.Inventory.Dispatch.RecordAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Dispatch.RecordAdapter.Export,
  for: Corpus.Inventory.Dispatch.RecordAdapter.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Dispatch.RecordAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Dispatch.RecordAdapter.Export.export(record, options)}
    end
  end
end
