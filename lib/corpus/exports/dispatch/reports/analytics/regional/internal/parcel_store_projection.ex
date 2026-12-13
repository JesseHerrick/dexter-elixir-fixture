defprotocol Corpus.Dispatch.Reports.Analytics.Regional.Internal.ParcelStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Reports.Analytics.Regional.Internal.ParcelStore.Export,
  for: Corpus.Dispatch.Reports.Analytics.Regional.Internal.ParcelStore.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Reports.Analytics.Regional.Internal.ParcelStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Dispatch.Reports.Analytics.Regional.Internal.ParcelStore.Export.export(
         record,
         options
       )}
    end
  end
end
