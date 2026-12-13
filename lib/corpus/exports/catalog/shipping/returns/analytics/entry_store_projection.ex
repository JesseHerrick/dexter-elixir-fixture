defprotocol Corpus.Catalog.Shipping.Returns.Analytics.EntryStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Shipping.Returns.Analytics.EntryStore.Export,
  for: Corpus.Catalog.Shipping.Returns.Analytics.EntryStore.Schema do
  def export(%{id: id, entry_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Shipping.Returns.Analytics.EntryStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Shipping.Returns.Analytics.EntryStore.Export.export(record, options)}
    end
  end
end
