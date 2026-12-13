defprotocol Corpus.Catalog.Billing.Routing.Regional.Shared.Regional.ParcelPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Billing.Routing.Regional.Shared.Regional.ParcelPlanner.Export,
  for: Corpus.Catalog.Billing.Routing.Regional.Shared.Regional.ParcelPlanner.Schema do
  def export(%{id: id, parcel_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Billing.Routing.Regional.Shared.Regional.ParcelPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Billing.Routing.Regional.Shared.Regional.ParcelPlanner.Export.export(
         record,
         options
       )}
    end
  end
end
