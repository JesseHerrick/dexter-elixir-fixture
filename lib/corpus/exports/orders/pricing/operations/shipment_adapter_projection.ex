defprotocol Corpus.Orders.Pricing.Operations.ShipmentAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Pricing.Operations.ShipmentAdapter.Export,
  for: Corpus.Orders.Pricing.Operations.ShipmentAdapter.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Pricing.Operations.ShipmentAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Pricing.Operations.ShipmentAdapter.Export.export(record, options)}
    end
  end
end
