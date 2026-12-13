defprotocol Corpus.Orders.Returns.ShipmentFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Returns.ShipmentFormatter.Export,
  for: Corpus.Orders.Returns.ShipmentFormatter.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Returns.ShipmentFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Returns.ShipmentFormatter.Export.export(record, options)}
    end
  end
end
