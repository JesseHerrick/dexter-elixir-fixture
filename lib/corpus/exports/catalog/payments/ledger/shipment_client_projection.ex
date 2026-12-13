defprotocol Corpus.Catalog.Payments.Ledger.ShipmentClient.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Payments.Ledger.ShipmentClient.Export,
  for: Corpus.Catalog.Payments.Ledger.ShipmentClient.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Payments.Ledger.ShipmentClient.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Payments.Ledger.ShipmentClient.Export.export(record, options)}
    end
  end
end
