defprotocol Corpus.Shipping.Reports.ShipmentHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Reports.ShipmentHandler.Export,
  for: Corpus.Shipping.Reports.ShipmentHandler.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Reports.ShipmentHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Reports.ShipmentHandler.Export.export(record, options)}
    end
  end
end
