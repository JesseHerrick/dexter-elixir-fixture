defprotocol Corpus.Catalog.Support.Dispatch.Regional.Regional.Analytics.ParcelRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Support.Dispatch.Regional.Regional.Analytics.ParcelRegistry.Export,
  for: Corpus.Catalog.Support.Dispatch.Regional.Regional.Analytics.ParcelRegistry.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Support.Dispatch.Regional.Regional.Analytics.ParcelRegistry.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Support.Dispatch.Regional.Regional.Analytics.ParcelRegistry.Export.export(
         record,
         options
       )}
    end
  end
end
