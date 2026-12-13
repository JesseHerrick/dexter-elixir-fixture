defprotocol Corpus.Inventory.Catalog.Operations.Operations.Analytics.ShipmentDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Catalog.Operations.Operations.Analytics.ShipmentDecoder.Export,
  for: Corpus.Inventory.Catalog.Operations.Operations.Analytics.ShipmentDecoder.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Catalog.Operations.Operations.Analytics.ShipmentDecoder.Export,
  for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Inventory.Catalog.Operations.Operations.Analytics.ShipmentDecoder.Export.export(
         record,
         options
       )}
    end
  end
end
