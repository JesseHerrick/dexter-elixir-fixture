defprotocol Corpus.Orders.Payments.Archive.Regional.Analytics.ParcelClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Payments.Archive.Regional.Analytics.ParcelClient.Export,
  for: Corpus.Orders.Payments.Archive.Regional.Analytics.ParcelClient.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Payments.Archive.Regional.Analytics.ParcelClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Orders.Payments.Archive.Regional.Analytics.ParcelClient.Export.export(
         record,
         options
       )}
    end
  end
end
