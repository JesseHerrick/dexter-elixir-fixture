defprotocol Corpus.Catalog.Shipping.Support.Internal.RouteWriter.Export do
  @spec export(t(), map()) :: map()
  def export(record, options)
end

defimpl Corpus.Catalog.Shipping.Support.Internal.RouteWriter.Export,
  for: Corpus.Catalog.Shipping.Support.Internal.RouteWriter.Schema do
  def export(%{id: id, route_key: key} = record, options) do
    %{id: id, key: key}
    |> Map.merge(Map.take(record, Map.get(options, :include, [:priority])))
  end
end

defimpl Corpus.Catalog.Shipping.Support.Internal.RouteWriter.Export, for: List do
  def export(records, options) do
    for %{id: id} = record <- records, into: %{} do
      {id, Corpus.Catalog.Shipping.Support.Internal.RouteWriter.Export.export(record, options)}
    end
  end
end
