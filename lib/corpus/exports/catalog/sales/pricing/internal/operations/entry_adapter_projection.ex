defprotocol Corpus.Catalog.Sales.Pricing.Internal.Operations.EntryAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Sales.Pricing.Internal.Operations.EntryAdapter.Export,
  for: Corpus.Catalog.Sales.Pricing.Internal.Operations.EntryAdapter.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Sales.Pricing.Internal.Operations.EntryAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Sales.Pricing.Internal.Operations.EntryAdapter.Export.export(
         record,
         options
       )}
    end
  end
end
