defprotocol Corpus.Dispatch.Pricing.RouteRouter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Dispatch.Pricing.RouteRouter.Export,
  for: Corpus.Dispatch.Pricing.RouteRouter.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Dispatch.Pricing.RouteRouter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Dispatch.Pricing.RouteRouter.Export.export(record, options)}
    end
  end
end
