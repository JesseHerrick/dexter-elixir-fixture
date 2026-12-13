defprotocol Corpus.Returns.Events.ShipmentHandler.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Events.ShipmentHandler.Export,
  for: Corpus.Returns.Events.ShipmentHandler.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Events.ShipmentHandler.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Events.ShipmentHandler.Export.export(record, options)}
    end
  end
end
