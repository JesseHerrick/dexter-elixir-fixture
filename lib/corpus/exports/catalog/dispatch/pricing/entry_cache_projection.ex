defprotocol Corpus.Catalog.Dispatch.Pricing.EntryCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Dispatch.Pricing.EntryCache.Export,
  for: Corpus.Catalog.Dispatch.Pricing.EntryCache.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Dispatch.Pricing.EntryCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Dispatch.Pricing.EntryCache.Export.export(record, options)}
    end
  end
end
