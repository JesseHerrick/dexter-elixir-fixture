defprotocol Corpus.Catalog.Returns.Shipping.Regional.ParcelMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Returns.Shipping.Regional.ParcelMapper.Export,
  for: Corpus.Catalog.Returns.Shipping.Regional.ParcelMapper.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Returns.Shipping.Regional.ParcelMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Returns.Shipping.Regional.ParcelMapper.Export.export(record, options)}
    end
  end
end
