defprotocol Corpus.Finance.Sales.ParcelTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Finance.Sales.ParcelTracker.Export,
  for: Corpus.Finance.Sales.ParcelTracker.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Finance.Sales.ParcelTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Finance.Sales.ParcelTracker.Export.export(record, options)}
    end
  end
end
