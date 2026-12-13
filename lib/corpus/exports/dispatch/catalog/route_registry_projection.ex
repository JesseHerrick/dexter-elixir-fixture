defprotocol Corpus.Dispatch.Catalog.RouteRegistry.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Catalog.RouteRegistry.Export,
  for: Corpus.Dispatch.Catalog.RouteRegistry.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Catalog.RouteRegistry.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Catalog.RouteRegistry.Export.export(record, options)}
    end
  end
end
