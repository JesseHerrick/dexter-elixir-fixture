defprotocol Corpus.Catalog.Billing.Sales.EntryCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Billing.Sales.EntryCache.Export,
  for: Corpus.Catalog.Billing.Sales.EntryCache.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Billing.Sales.EntryCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Billing.Sales.EntryCache.Export.export(record, options)}
    end
  end
end
