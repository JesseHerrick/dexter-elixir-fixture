defprotocol Corpus.Catalog.Shipping.Routing.Regional.Analytics.ParcelEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Shipping.Routing.Regional.Analytics.ParcelEncoder.Export,
  for: Corpus.Catalog.Shipping.Routing.Regional.Analytics.ParcelEncoder.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Shipping.Routing.Regional.Analytics.ParcelEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Shipping.Routing.Regional.Analytics.ParcelEncoder.Export.export(
         record,
         options
       )}
    end
  end
end
