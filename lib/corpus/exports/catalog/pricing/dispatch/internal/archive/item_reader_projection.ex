defprotocol Corpus.Catalog.Pricing.Dispatch.Internal.Archive.ItemReader.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Pricing.Dispatch.Internal.Archive.ItemReader.Export,
  for: Corpus.Catalog.Pricing.Dispatch.Internal.Archive.ItemReader.Schema do
  def export(%{id: id, item_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Pricing.Dispatch.Internal.Archive.ItemReader.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Pricing.Dispatch.Internal.Archive.ItemReader.Export.export(record, options)}
    end
  end
end
