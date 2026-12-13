defprotocol Corpus.Reports.Payments.Regional.ShipmentWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Payments.Regional.ShipmentWriter.Export,
  for: Corpus.Reports.Payments.Regional.ShipmentWriter.Schema do
  def export(%{id: id, shipment_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Payments.Regional.ShipmentWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Payments.Regional.ShipmentWriter.Export.export(record, options)}
    end
  end
end
