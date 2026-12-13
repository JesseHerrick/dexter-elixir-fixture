defprotocol Corpus.Shipping.Catalog.ShipmentStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Shipping.Catalog.ShipmentStore.Export,
  for: Corpus.Shipping.Catalog.ShipmentStore.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Shipping.Catalog.ShipmentStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Shipping.Catalog.ShipmentStore.Export.export(record, options)}
    end
  end
end
