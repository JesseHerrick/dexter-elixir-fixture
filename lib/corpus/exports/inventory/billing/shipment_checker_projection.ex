defprotocol Corpus.Inventory.Billing.ShipmentChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Inventory.Billing.ShipmentChecker.Export,
  for: Corpus.Inventory.Billing.ShipmentChecker.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Inventory.Billing.ShipmentChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Inventory.Billing.ShipmentChecker.Export.export(record, options)}
    end
  end
end
