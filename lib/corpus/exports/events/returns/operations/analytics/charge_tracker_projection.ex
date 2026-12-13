defprotocol Corpus.Events.Returns.Operations.Analytics.ChargeTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Returns.Operations.Analytics.ChargeTracker.Export,
  for: Corpus.Events.Returns.Operations.Analytics.ChargeTracker.Schema do
  def export(%{id: id, charge_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Returns.Operations.Analytics.ChargeTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Events.Returns.Operations.Analytics.ChargeTracker.Export.export(record, options)}
    end
  end
end
