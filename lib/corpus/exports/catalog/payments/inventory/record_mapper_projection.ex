defprotocol Corpus.Catalog.Payments.Inventory.RecordMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Payments.Inventory.RecordMapper.Export,
  for: Corpus.Catalog.Payments.Inventory.RecordMapper.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Payments.Inventory.RecordMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Payments.Inventory.RecordMapper.Export.export(record, options)}
    end
  end
end
