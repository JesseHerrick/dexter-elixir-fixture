defprotocol Corpus.Routing.Sales.Regional.Archive.RouteChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Routing.Sales.Regional.Archive.RouteChecker.Export,
  for: Corpus.Routing.Sales.Regional.Archive.RouteChecker.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Routing.Sales.Regional.Archive.RouteChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Routing.Sales.Regional.Archive.RouteChecker.Export.export(record, options)}
    end
  end
end
