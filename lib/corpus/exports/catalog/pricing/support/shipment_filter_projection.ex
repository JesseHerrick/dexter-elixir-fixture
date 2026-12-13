defprotocol Corpus.Catalog.Pricing.Support.ShipmentFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Pricing.Support.ShipmentFilter.Export,
  for: Corpus.Catalog.Pricing.Support.ShipmentFilter.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Pricing.Support.ShipmentFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Pricing.Support.ShipmentFilter.Export.export(record, options)}
    end
  end
end
