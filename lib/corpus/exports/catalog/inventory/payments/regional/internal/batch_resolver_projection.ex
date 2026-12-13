defprotocol Corpus.Catalog.Inventory.Payments.Regional.Internal.BatchResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Inventory.Payments.Regional.Internal.BatchResolver.Export,
  for: Corpus.Catalog.Inventory.Payments.Regional.Internal.BatchResolver.Schema do
  def export(%{id: id, batch_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Inventory.Payments.Regional.Internal.BatchResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Inventory.Payments.Regional.Internal.BatchResolver.Export.export(
         record,
         options
       )}
    end
  end
end
