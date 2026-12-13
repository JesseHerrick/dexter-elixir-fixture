defprotocol Corpus.Catalog.Sales.Inventory.Internal.Shared.Regional.Internal.AccountWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Sales.Inventory.Internal.Shared.Regional.Internal.AccountWriter.Export,
  for: Corpus.Catalog.Sales.Inventory.Internal.Shared.Regional.Internal.AccountWriter.Schema do
  def export(%{id: id, account_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Sales.Inventory.Internal.Shared.Regional.Internal.AccountWriter.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Sales.Inventory.Internal.Shared.Regional.Internal.AccountWriter.Export.export(
         record,
         options
       )}
    end
  end
end
