defprotocol Corpus.Reports.Sales.Shared.Internal.RouteFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Reports.Sales.Shared.Internal.RouteFormatter.Export,
  for: Corpus.Reports.Sales.Shared.Internal.RouteFormatter.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Reports.Sales.Shared.Internal.RouteFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Reports.Sales.Shared.Internal.RouteFormatter.Export.export(record, options)}
    end
  end
end
