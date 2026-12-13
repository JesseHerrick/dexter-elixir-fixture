defprotocol Corpus.Catalog.Dispatch.Payments.Regional.RouteFilter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Dispatch.Payments.Regional.RouteFilter.Export,
  for: Corpus.Catalog.Dispatch.Payments.Regional.RouteFilter.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Dispatch.Payments.Regional.RouteFilter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Dispatch.Payments.Regional.RouteFilter.Export.export(record, options)}
    end
  end
end
