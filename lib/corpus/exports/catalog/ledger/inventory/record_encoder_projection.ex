defprotocol Corpus.Catalog.Ledger.Inventory.RecordEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Ledger.Inventory.RecordEncoder.Export,
  for: Corpus.Catalog.Ledger.Inventory.RecordEncoder.Schema do
  def export(%{id: id, record_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Ledger.Inventory.RecordEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Ledger.Inventory.RecordEncoder.Export.export(record, options)}
    end
  end
end
