defprotocol Corpus.Returns.Finance.Internal.Shared.ShipmentFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Returns.Finance.Internal.Shared.ShipmentFilter.Export,
  for: Corpus.Returns.Finance.Internal.Shared.ShipmentFilter.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Returns.Finance.Internal.Shared.ShipmentFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Returns.Finance.Internal.Shared.ShipmentFilter.Export.export(record, options)}
    end
  end
end
