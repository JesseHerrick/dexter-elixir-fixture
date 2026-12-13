defprotocol Corpus.Shipping.Inventory.Analytics.ShipmentBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Inventory.Analytics.ShipmentBuilder.Export,
  for: Corpus.Shipping.Inventory.Analytics.ShipmentBuilder.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Inventory.Analytics.ShipmentBuilder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Inventory.Analytics.ShipmentBuilder.Export.export(record, options)}
    end
  end
end
