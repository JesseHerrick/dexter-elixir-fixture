defprotocol Corpus.Reports.Reports.ChargeTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Reports.ChargeTracker.Export,
  for: Corpus.Reports.Reports.ChargeTracker.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Reports.ChargeTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Reports.ChargeTracker.Export.export(record, options)}
    end
  end
end
