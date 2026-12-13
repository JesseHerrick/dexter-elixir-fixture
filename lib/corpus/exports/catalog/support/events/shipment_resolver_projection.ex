defprotocol Corpus.Catalog.Support.Events.ShipmentResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Support.Events.ShipmentResolver.Export,
  for: Corpus.Catalog.Support.Events.ShipmentResolver.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Support.Events.ShipmentResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Support.Events.ShipmentResolver.Export.export(record, options)}
    end
  end
end
