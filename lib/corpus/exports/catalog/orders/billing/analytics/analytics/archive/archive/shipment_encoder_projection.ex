defprotocol Corpus.Catalog.Orders.Billing.Analytics.Analytics.Archive.Archive.ShipmentEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Orders.Billing.Analytics.Analytics.Archive.Archive.ShipmentEncoder.Export,
  for: Corpus.Catalog.Orders.Billing.Analytics.Analytics.Archive.Archive.ShipmentEncoder.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Orders.Billing.Analytics.Analytics.Archive.Archive.ShipmentEncoder.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Catalog.Orders.Billing.Analytics.Analytics.Archive.Archive.ShipmentEncoder.Export.export(
         record,
         options
       )}
    end
  end
end
