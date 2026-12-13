defprotocol Corpus.Catalog.Pricing.Events.RouteValidator.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Pricing.Events.RouteValidator.Export,
  for: Corpus.Catalog.Pricing.Events.RouteValidator.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Pricing.Events.RouteValidator.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Pricing.Events.RouteValidator.Export.export(record, options)}
    end
  end
end
