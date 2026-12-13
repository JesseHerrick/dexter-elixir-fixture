defprotocol Corpus.Dispatch.Events.Operations.Analytics.Regional.RouteStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Events.Operations.Analytics.Regional.RouteStore.Export,
  for: Corpus.Dispatch.Events.Operations.Analytics.Regional.RouteStore.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Events.Operations.Analytics.Regional.RouteStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id,
       Corpus.Dispatch.Events.Operations.Analytics.Regional.RouteStore.Export.export(
         record,
         options
       )}
    end
  end
end
