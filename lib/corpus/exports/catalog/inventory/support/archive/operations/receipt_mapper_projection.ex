defprotocol Corpus.Catalog.Inventory.Support.Archive.Operations.ReceiptMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Inventory.Support.Archive.Operations.ReceiptMapper.Export,
  for: Corpus.Catalog.Inventory.Support.Archive.Operations.ReceiptMapper.Schema do
  def export(%{id: id, receipt_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Inventory.Support.Archive.Operations.ReceiptMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Inventory.Support.Archive.Operations.ReceiptMapper.Export.export(
         record,
         options
       )}
    end
  end
end
