defprotocol Corpus.Ledger.Catalog.ShipmentRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Ledger.Catalog.ShipmentRouter.Export,
  for: Corpus.Ledger.Catalog.ShipmentRouter.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Ledger.Catalog.ShipmentRouter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Ledger.Catalog.ShipmentRouter.Export.export(record, options)}
    end
  end
end
