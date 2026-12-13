defprotocol Corpus.Catalog.Support.Catalog.ItemEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Support.Catalog.ItemEncoder.Export,
  for: Corpus.Catalog.Support.Catalog.ItemEncoder.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Support.Catalog.ItemEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Support.Catalog.ItemEncoder.Export.export(record, options)}
    end
  end
end
