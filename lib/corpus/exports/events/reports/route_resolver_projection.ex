defprotocol Corpus.Events.Reports.RouteResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Events.Reports.RouteResolver.Export,
  for: Corpus.Events.Reports.RouteResolver.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Events.Reports.RouteResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Events.Reports.RouteResolver.Export.export(record, options)}
    end
  end
end
