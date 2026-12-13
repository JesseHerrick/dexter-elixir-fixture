defprotocol Corpus.Reports.Routing.Internal.ChargeDecoder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Routing.Internal.ChargeDecoder.Export,
  for: Corpus.Reports.Routing.Internal.ChargeDecoder.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Routing.Internal.ChargeDecoder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Routing.Internal.ChargeDecoder.Export.export(record, options)}
    end
  end
end
