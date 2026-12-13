defprotocol Corpus.Orders.Sales.RouteCache.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Sales.RouteCache.Export, for: Corpus.Orders.Sales.RouteCache.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Sales.RouteCache.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Sales.RouteCache.Export.export(record, options)}
    end
  end
end
