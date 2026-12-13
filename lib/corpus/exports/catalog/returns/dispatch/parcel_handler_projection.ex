defprotocol Corpus.Catalog.Returns.Dispatch.ParcelHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Returns.Dispatch.ParcelHandler.Export,
  for: Corpus.Catalog.Returns.Dispatch.ParcelHandler.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Returns.Dispatch.ParcelHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Returns.Dispatch.ParcelHandler.Export.export(record, options)}
    end
  end
end
