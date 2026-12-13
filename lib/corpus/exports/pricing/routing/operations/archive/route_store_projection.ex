defprotocol Corpus.Pricing.Routing.Operations.Archive.RouteStore.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Pricing.Routing.Operations.Archive.RouteStore.Export,
  for: Corpus.Pricing.Routing.Operations.Archive.RouteStore.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Pricing.Routing.Operations.Archive.RouteStore.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Pricing.Routing.Operations.Archive.RouteStore.Export.export(record, options)}
    end
  end
end
