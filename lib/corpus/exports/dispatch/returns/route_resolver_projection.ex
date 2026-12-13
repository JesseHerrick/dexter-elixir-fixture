defprotocol Corpus.Dispatch.Returns.RouteResolver.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Returns.RouteResolver.Export,
  for: Corpus.Dispatch.Returns.RouteResolver.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Returns.RouteResolver.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Returns.RouteResolver.Export.export(record, options)}
    end
  end
end
