defprotocol Corpus.Billing.Events.Shared.Analytics.RouteTracker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Billing.Events.Shared.Analytics.RouteTracker.Export,
  for: Corpus.Billing.Events.Shared.Analytics.RouteTracker.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Billing.Events.Shared.Analytics.RouteTracker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Billing.Events.Shared.Analytics.RouteTracker.Export.export(record, options)}
    end
  end
end
