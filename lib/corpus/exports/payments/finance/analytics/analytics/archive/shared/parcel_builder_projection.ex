defprotocol Corpus.Payments.Finance.Analytics.Analytics.Archive.Shared.ParcelBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Finance.Analytics.Analytics.Archive.Shared.ParcelBuilder.Export,
  for: Corpus.Payments.Finance.Analytics.Analytics.Archive.Shared.ParcelBuilder.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Finance.Analytics.Analytics.Archive.Shared.ParcelBuilder.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Payments.Finance.Analytics.Analytics.Archive.Shared.ParcelBuilder.Export.export(
         record,
         options
       )}
    end
  end
end
