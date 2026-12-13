defprotocol Corpus.Catalog.Shipping.Inventory.RecordEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Shipping.Inventory.RecordEncoder.Export,
  for: Corpus.Catalog.Shipping.Inventory.RecordEncoder.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Shipping.Inventory.RecordEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Shipping.Inventory.RecordEncoder.Export.export(record, options)}
    end
  end
end
