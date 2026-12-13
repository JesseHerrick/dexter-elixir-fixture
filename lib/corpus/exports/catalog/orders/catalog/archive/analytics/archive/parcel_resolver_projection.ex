defprotocol Corpus.Catalog.Orders.Catalog.Archive.Analytics.Archive.ParcelResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Orders.Catalog.Archive.Analytics.Archive.ParcelResolver.Export,
  for: Corpus.Catalog.Orders.Catalog.Archive.Analytics.Archive.ParcelResolver.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Orders.Catalog.Archive.Analytics.Archive.ParcelResolver.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Orders.Catalog.Archive.Analytics.Archive.ParcelResolver.Export.export(
         record,
         options
       )}
    end
  end
end
