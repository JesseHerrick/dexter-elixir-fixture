defprotocol Corpus.Payments.Inventory.Shared.RouteResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Payments.Inventory.Shared.RouteResolver.Export,
  for: Corpus.Payments.Inventory.Shared.RouteResolver.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Payments.Inventory.Shared.RouteResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Payments.Inventory.Shared.RouteResolver.Export.export(record, options)}
    end
  end
end
