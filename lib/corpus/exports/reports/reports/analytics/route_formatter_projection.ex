defprotocol Corpus.Reports.Reports.Analytics.RouteFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Reports.Analytics.RouteFormatter.Export,
  for: Corpus.Reports.Reports.Analytics.RouteFormatter.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Reports.Analytics.RouteFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Reports.Analytics.RouteFormatter.Export.export(record, options)}
    end
  end
end
