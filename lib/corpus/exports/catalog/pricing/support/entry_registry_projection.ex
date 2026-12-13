defprotocol Corpus.Catalog.Pricing.Support.EntryRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Pricing.Support.EntryRegistry.Export,
  for: Corpus.Catalog.Pricing.Support.EntryRegistry.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Pricing.Support.EntryRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Pricing.Support.EntryRegistry.Export.export(record, options)}
    end
  end
end
