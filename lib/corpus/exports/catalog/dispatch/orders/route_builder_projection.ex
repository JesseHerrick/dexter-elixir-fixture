defprotocol Corpus.Catalog.Dispatch.Orders.RouteBuilder.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Dispatch.Orders.RouteBuilder.Export,
  for: Corpus.Catalog.Dispatch.Orders.RouteBuilder.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Dispatch.Orders.RouteBuilder.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Dispatch.Orders.RouteBuilder.Export.export(record, options)}
    end
  end
end
