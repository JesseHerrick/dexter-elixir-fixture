defprotocol Corpus.Pricing.Orders.Regional.ShipmentDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Orders.Regional.ShipmentDecoder.Export,
  for: Corpus.Pricing.Orders.Regional.ShipmentDecoder.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Orders.Regional.ShipmentDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Orders.Regional.ShipmentDecoder.Export.export(record, options)}
    end
  end
end
