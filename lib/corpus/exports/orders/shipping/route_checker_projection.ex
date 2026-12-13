defprotocol Corpus.Orders.Shipping.RouteChecker.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Orders.Shipping.RouteChecker.Export,
  for: Corpus.Orders.Shipping.RouteChecker.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Orders.Shipping.RouteChecker.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Orders.Shipping.RouteChecker.Export.export(record, options)}
    end
  end
end
