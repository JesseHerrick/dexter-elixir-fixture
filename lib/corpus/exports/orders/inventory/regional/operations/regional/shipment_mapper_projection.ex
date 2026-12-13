defprotocol Corpus.Orders.Inventory.Regional.Operations.Regional.ShipmentMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Inventory.Regional.Operations.Regional.ShipmentMapper.Export,
  for: Corpus.Orders.Inventory.Regional.Operations.Regional.ShipmentMapper.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Inventory.Regional.Operations.Regional.ShipmentMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Orders.Inventory.Regional.Operations.Regional.ShipmentMapper.Export.export(
         record,
         options
       )}
    end
  end
end
