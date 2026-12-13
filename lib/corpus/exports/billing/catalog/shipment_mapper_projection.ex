defprotocol Corpus.Billing.Catalog.ShipmentMapper.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Catalog.ShipmentMapper.Export,
  for: Corpus.Billing.Catalog.ShipmentMapper.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Catalog.ShipmentMapper.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Catalog.ShipmentMapper.Export.export(record, options)}
    end
  end
end
