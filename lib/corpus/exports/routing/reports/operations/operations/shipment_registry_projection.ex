defprotocol Corpus.Routing.Reports.Operations.Operations.ShipmentRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Reports.Operations.Operations.ShipmentRegistry.Export,
  for: Corpus.Routing.Reports.Operations.Operations.ShipmentRegistry.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Reports.Operations.Operations.ShipmentRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Routing.Reports.Operations.Operations.ShipmentRegistry.Export.export(
         record,
         options
       )}
    end
  end
end
