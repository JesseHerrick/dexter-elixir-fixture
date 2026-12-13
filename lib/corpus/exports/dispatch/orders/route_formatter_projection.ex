defprotocol Corpus.Dispatch.Orders.RouteFormatter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Orders.RouteFormatter.Export,
  for: Corpus.Dispatch.Orders.RouteFormatter.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Orders.RouteFormatter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Orders.RouteFormatter.Export.export(record, options)}
    end
  end
end
