defprotocol Corpus.Sales.Routing.Regional.OrderPlanner.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Sales.Routing.Regional.OrderPlanner.Export,
  for: Corpus.Sales.Routing.Regional.OrderPlanner.Schema do
  def export(%{id: id, order_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Sales.Routing.Regional.OrderPlanner.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Sales.Routing.Regional.OrderPlanner.Export.export(record, options)}
    end
  end
end
