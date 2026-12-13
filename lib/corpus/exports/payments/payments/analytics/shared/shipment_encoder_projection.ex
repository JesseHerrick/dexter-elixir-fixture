defprotocol Corpus.Payments.Payments.Analytics.Shared.ShipmentEncoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Payments.Analytics.Shared.ShipmentEncoder.Export,
  for: Corpus.Payments.Payments.Analytics.Shared.ShipmentEncoder.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Payments.Analytics.Shared.ShipmentEncoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Payments.Payments.Analytics.Shared.ShipmentEncoder.Export.export(record, options)}
    end
  end
end
