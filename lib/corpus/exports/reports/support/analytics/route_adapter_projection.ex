defprotocol Corpus.Reports.Support.Analytics.RouteAdapter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Support.Analytics.RouteAdapter.Export,
  for: Corpus.Reports.Support.Analytics.RouteAdapter.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Support.Analytics.RouteAdapter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Support.Analytics.RouteAdapter.Export.export(record, options)}
    end
  end
end
